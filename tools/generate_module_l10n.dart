// ignore_for_file: avoid_slow_async_io, strict_raw_type, always_specify_types

import 'dart:convert';
import 'dart:io';
import 'package:path/path.dart' as p;
import 'package:googleapis/sheets/v4.dart' as sheets;
import 'package:googleapis_auth/auth_io.dart';

// Google Sheets configuration
const String SPREADSHEET_ID = '1Enc75DPJB0aXWTd9r3MrfElQJ3yUYFeur_yfpwgo_u0';

// List of supported languages which will create intl_XX.arb files
const List<String> LANGUAGES = <String>['english', 'thai', 'indonesian'];
// Map of language names to their short codes (e.g., 'english' -> 'en')
const Map<String, String> LANGUAGE_CODES = <String, String>{
  'english': 'en',
  'thai': 'th',
  'indonesian': 'id',
};

// Function to get the latest date-formatted sheet name
Future<String> getLatestSheetName(sheets.SheetsApi sheetsApi) async {
  print('Fetching sheet names...');

  final sheets.Spreadsheet spreadsheet = await sheetsApi.spreadsheets.get(SPREADSHEET_ID);

  if (spreadsheet.sheets == null || spreadsheet.sheets!.isEmpty) {
    print('Error: No sheets found in the spreadsheet');
    exit(1);
  }

  DateTime? latestDate;
  String? latestSheetName;

  for (final sheets.Sheet sheet in spreadsheet.sheets!) {
    final String? sheetName = sheet.properties?.title;
    if (sheetName == null) continue;

    // Try to parse the sheet name as a date in YYYY-MM-DD format
    try {
      final DateTime parsedDate = DateTime.parse(sheetName);

      if (latestDate == null || parsedDate.isAfter(latestDate)) {
        latestDate = parsedDate;
        latestSheetName = sheetName;
      }
    } catch (e) {
      print('Warning: Sheet name "$sheetName" is not parseable as YYYY-MM-DD date format. Ignoring.');
    }
  }

  if (latestSheetName == null) {
    print('Error: No sheets with valid YYYY-MM-DD date format found');
    exit(1);
  }

  print('Selected latest sheet: $latestSheetName');
  return latestSheetName;
}

// Function to fetch data from Google Sheets
Future<List<List<dynamic>>> fetchDataFromGoogleSheets(String serviceAccountPath) async {
  print('Authenticating with Google Sheets API...');

  // Load service account credentials
  final File serviceAccountFile = File(serviceAccountPath);
  if (!serviceAccountFile.existsSync()) {
    print('Error: Service account file not found at: $serviceAccountPath');
    exit(1);
  }

  final String serviceAccountJson = await serviceAccountFile.readAsString();
  final Map<String, dynamic> credentials = json.decode(serviceAccountJson) as Map<String, dynamic>;

  // Create service account credentials
  final ServiceAccountCredentials serviceCredentials = ServiceAccountCredentials.fromJson(credentials);

  // Authenticate and create client
  final AuthClient client = await clientViaServiceAccount(
    serviceCredentials,
    [sheets.SheetsApi.spreadsheetsReadonlyScope],
  );

  try {
    final sheets.SheetsApi sheetsApi = sheets.SheetsApi(client);

    // Get the latest date-formatted sheet name
    final String sheetName = await getLatestSheetName(sheetsApi);

    print('Fetching data from Google Sheets...');

    // Get all values from the sheet
    final sheets.ValueRange response = await sheetsApi.spreadsheets.values.get(
      SPREADSHEET_ID,
      sheetName,
    );

    if (response.values == null || response.values!.isEmpty) {
      print('Error: No data found in the sheet');
      exit(1);
    }

    // Use the response values directly instead of converting to CSV
    final List<List<dynamic>> rows = response.values!;

    print('Successfully fetched ${rows.length} rows from Google Sheets');
    return rows;

  } finally {
    client.close();
  }
}

void main(List<String> arguments) async {
  // 1. Argument validation - allow empty arguments for all modules (normalize to lowercase)
  final String? specificModuleName = arguments.isNotEmpty ? arguments.first.toLowerCase() : null;

  if (specificModuleName == null) {
    print('No module specified - processing ALL modules from spreadsheet');
    print('Usage: dart run tools/generate_module_l10n.dart [module_name]');
    print('Example: dart run tools/generate_module_l10n.dart app (for specific module)');
    print('Example: dart run tools/generate_module_l10n.dart (for all modules)');
  } else {
    print('--- Starting localization generation for module: $specificModuleName ---');
  }

  // Zbudowanie ścieżki do katalogu głównego projektu
  final String scriptDir = p.dirname(Platform.script.toFilePath());
  final String projectRoot = p.normalize(p.join(scriptDir, '..'));

  // Service account path - hardcoded
  final String serviceAccountPath = p.join(projectRoot, 'tools/l10n_downloader_service_account_key.json');

  // 2. Fetch data from Google Sheets
  final List<List<dynamic>> rows = await fetchDataFromGoogleSheets(serviceAccountPath);

  if (rows.isEmpty || rows.length < 2) {
    print('Error: No data found in the sheet or insufficient rows.');
    exit(1);
  }

  // Headers
  final List<String> headers = rows.first.map((h) => h.toString().toLowerCase().trim()).toList();
  final Iterable<List> data = rows.skip(1);

  // Expected columns
  const List<String> requiredColumns = <String>[
    'module',
    'key',
    'english',
    'thai',
    'indonesian',
    'context (optional)',
    'link (optional)',
  ];
  if (!requiredColumns.every((String col) => headers.contains(col))) {
    print('Error: Data headers do not match the required standard: $requiredColumns');
    print('Found headers: $headers');
    exit(1);
  }

  // 3. Collect all unique modules if no specific module is specified
  final Set<String> modulesToProcess = <String>{};

  if (specificModuleName != null) {
    modulesToProcess.add(specificModuleName); // already lowercase
  } else {
    // Extract all unique modules from the data (normalized to lowercase)
    for (final List row in data) {
      final List<String> paddedRow = List<String>.filled(headers.length, '');
      for (int i = 0; i < row.length && i < headers.length; i++) {
        paddedRow[i] = row[i]?.toString().trim() ?? '';
      }
      final Map<String, String> rowMap = Map.fromIterables(headers, paddedRow);
      final String? currentModule = rowMap['module']?.toLowerCase();
      if (currentModule != null && currentModule.isNotEmpty) {
        modulesToProcess.add(currentModule);
      }
    }

    if (modulesToProcess.isEmpty) {
      print('Error: No modules found in the spreadsheet data.');
      exit(1);
    }

    print('Found ${modulesToProcess.length} modules to process: ${modulesToProcess.join(', ')}');
  }

  // 4. Process each module
  int totalEntriesProcessed = 0;

  for (final String moduleName in modulesToProcess) {
    print('\n--- Processing module: $moduleName ---');

    // Setup output directory and load existing ARB files
    final String outputDir = p.join(projectRoot, 'modules', moduleName, 'lib', 'l10n');
    final Directory dir = Directory(outputDir);

    // Ensure the module directory structure exists or can be created
    if (!dir.existsSync()) {
      print('Output directory does not exist. Attempting to create: $outputDir');
      try {
        dir.createSync(recursive: true);
      } catch (e) {
        print('ERROR: Failed to create directory $outputDir. Skipping module $moduleName.');
        print('Details: $e');
        continue; // Skip this module and continue with others
      }
    }

    // Initialize fresh translation maps for each language to ensure overwriting.
    final Map<String, Map<String, dynamic>> translationsByLang = <String, Map<String, dynamic>>{};
    for (final String languageName in LANGUAGES) {
      final String arbLangKey = LANGUAGE_CODES[languageName]!;
      translationsByLang[languageName] = <String, dynamic>{'@@locale': arbLangKey};
    }
    // Track seen keys and duplicates (sheet row numbers) for this module
    final Set<String> seenKeys = <String>{};
    final Map<String, List<int>> duplicateKeyRows = <String, List<int>>{};

    // 5. Process data for this specific module
    int entriesFoundInData = 0;
    int sheetRowNumber = 2; // 1-based row index; header is row 1
    for (final List row in data) {
      // Ensure row has the same length as headers by padding with empty strings
      final List<String> paddedRow = List<String>.filled(headers.length, '');
      for (int i = 0; i < row.length && i < headers.length; i++) {
        paddedRow[i] = row[i]?.toString().trim() ?? '';
      }
      final Map<String, String> rowMap = Map.fromIterables(headers, paddedRow);
      final String? currentModule = rowMap['module']?.toLowerCase();
      final String? key = rowMap['key'];
      final String? context = rowMap['context (optional)']; // Used as description (@key)
      if (currentModule != moduleName) {
        sheetRowNumber++; // advance even if module doesn't match
        continue;
      }
      if (key == null || key.isEmpty) {
        sheetRowNumber++;
        continue;
      }
      // Duplicate detection
      if (seenKeys.contains(key)) {
        duplicateKeyRows.putIfAbsent(key, () => <int>[]).add(sheetRowNumber);
        sheetRowNumber++;
        continue; // Skip adding duplicate key translations
      }
      seenKeys.add(key);
      entriesFoundInData++;

      for (final String languageName in LANGUAGES) {
        final String translation = rowMap[languageName] ?? '';

        // Only include keys that have non-empty translations in the sheet.
        if (translation.isNotEmpty) {
          translationsByLang[languageName]![key] = translation;

          // Update metadata (@key description)
          final String metadataKey = '@$key';
          if (context != null && context.isNotEmpty) {
            translationsByLang[languageName]![metadataKey] = <String, String>{
              'description': context,
            };
          }
        }
        // If translation is empty, we do NOT add the key, ensuring overwrite semantics.
      }
    }

    // If duplicates found, abort before writing files.
    if (duplicateKeyRows.isNotEmpty) {
      print('ERROR: Duplicate localization keys detected for module "$moduleName".');
      duplicateKeyRows.forEach((String dupKey, List<int> rows) {
        // Include first occurrence row (which is not stored) by inferring? We only stored duplicate rows.
        print('  Key "$dupKey" appears multiple times');
      });
      print('Fix the spreadsheet so each key appears only once per module. Aborting.');
      exit(1);
    }

    if (entriesFoundInData == 0) {
      print('Warning: No keys found for module "$moduleName" in the data.');
      continue; // Skip to next module
    }

    // 6. Writing ARB files for this module
    translationsByLang.forEach((String languageName, Map<String, dynamic> values) {
      final String? arbLangKey = LANGUAGE_CODES[languageName];
      if (arbLangKey == null) return;

      final File file = File(p.join(outputDir, 'intl_$arbLangKey.arb'));

      // Create ordered map with @@locale as the first key
      final Map<String, dynamic> orderedValues = <String, dynamic>{
        '@@locale': arbLangKey,
      };

      // Add all other values except @@locale (to avoid duplication)
      values.forEach((String key, dynamic value) {
        if (key != '@@locale') {
          orderedValues[key] = value;
        }
      });

      // The writeAsStringSync method will OVERWRITE the file with the MERGED data.
      const JsonEncoder encoder = JsonEncoder.withIndent('  ');
      file.writeAsStringSync(encoder.convert(orderedValues), flush: true);

      print('✅ Generated ${p.basename(file.path)} (overwritten) in $outputDir');
    });

    print('Module $moduleName completed: $entriesFoundInData keys processed');
    totalEntriesProcessed += entriesFoundInData;
  }

  print('\n=== SUMMARY ===');
  print('Processed ${modulesToProcess.length} modules');
  print('Total entries processed: $totalEntriesProcessed');
  print('\nNext step: Run "flutter gen-l10n" in each module directory to generate Dart classes.');
}

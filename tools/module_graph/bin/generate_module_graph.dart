import 'dart:io';

import 'package:path/path.dart' as path;
import 'package:yaml/yaml.dart';

void main() async {
  final File outputFile = File('module_graph.md');
  final StringBuffer buffer = StringBuffer()
    // Start Mermaid graph
    ..writeln('```mermaid')
    ..writeln('graph TD');

  // Find all pubspec.yaml files
  final List<File> pubspecFiles = await findPubspecFiles();
  final Set<String> moduleNames = <String>{};
  final Map<String, Set<String>> edges = <String, Set<String>>{};

  // First pass: collect all module names
  for (final File pubspecFile in pubspecFiles) {
    final String content = await pubspecFile.readAsString();
    final Map<String, dynamic> yaml = loadYaml(content) as Map<String, dynamic>;
    final String moduleName = yaml['name'] as String;
    moduleNames.add(moduleName);
  }
  //   print(moduleNames);

  // Second pass: collect only dependencies between our modules
  for (final File pubspecFile in pubspecFiles) {
    final String content = await pubspecFile.readAsString();
    final Map<String, dynamic> yaml = loadYaml(content) as Map<String, dynamic>;
    final String moduleName = yaml['name'] as String;

    // Get dependencies
    final YamlMap? dependencies = yaml['dependencies'] as YamlMap?;
    if (dependencies != null) {
      for (final MapEntry<dynamic, dynamic> dep in dependencies.entries) {
        final String depName = dep.key as String;
        final dynamic depValue = dep.value;

        // Only consider dependencies that are in our moduleNames set
        if (depValue is YamlMap && depValue['path'] != null && moduleNames.contains(depName)) {
          edges.putIfAbsent(moduleName, () => <String>{}).add(depName);
        }
      }
    }
  }

  // Organize modules into layers
  final List<String> appModules = moduleNames.where((String name) => name == 'app').toList();
  final List<String> featureModules = moduleNames.where((String name) => name.startsWith('f_')).toList();
  final List<String> dataModules = moduleNames.where((String name) => name.startsWith('d_')).toList();
  final List<String> coreModules = moduleNames
      .where((String name) => !name.startsWith('f_') && !name.startsWith('d_') && name != 'app')
      .toList();

  // Output nodes in layers
  buffer.writeln('    subgraph App');
  for (final String module in appModules) {
    buffer.writeln('        $module[$module]');
  }
  buffer
    ..writeln('    end')
    ..writeln('    subgraph Features');
  for (final String module in featureModules) {
    buffer.writeln('        $module[$module]');
  }
  buffer
    ..writeln('    end')
    ..writeln('    subgraph Data');
  for (final String module in dataModules) {
    buffer.writeln('        $module[$module]');
  }
  buffer
    ..writeln('    end')
    ..writeln('    subgraph Core');
  for (final String module in coreModules) {
    buffer.writeln('        $module[$module]');
  }
  buffer.writeln('    end');

  // Output edges
  for (final MapEntry<String, Set<String>> entry in edges.entries) {
    final String source = entry.key;
    for (final String target in entry.value) {
      buffer.writeln('    $source --> $target');
    }
  }

  // Add styling with better text colors
  buffer
    ..writeln('    classDef default fill:#f9f9f9,stroke:#333,stroke-width:2px,color:#000;')
    ..writeln('    classDef app fill:#f3e5f5,stroke:#7b1fa2,stroke-width:2px,color:#4a148c;')
    ..writeln('    classDef feature fill:#e8f5e9,stroke:#2e7d32,stroke-width:2px,color:#1b5e20;')
    ..writeln('    classDef domain fill:#fff3e0,stroke:#e65100,stroke-width:2px,color:#bf360c;')
    ..writeln('    classDef core fill:#e1f5fe,stroke:#0288d1,stroke-width:2px,color:#01579b;');

  // Apply styles
  for (final String module in appModules) {
    buffer.writeln('    class $module app;');
  }
  for (final String module in featureModules) {
    buffer.writeln('    class $module feature;');
  }
  for (final String module in dataModules) {
    buffer.writeln('    class $module domain;');
  }
  for (final String module in coreModules) {
    buffer.writeln('    class $module core;');
  }

  // End Mermaid graph
  buffer.writeln('```');

  // Write to file
  await outputFile.writeAsString(buffer.toString());
  // ignore: avoid_print
  print('Module dependency graph has been generated in ${outputFile.path}');
}

Future<List<File>> findPubspecFiles() async {
  final List<File> pubspecFiles = <File>[];
  // Look for pubspec.yaml files in the modules directory
  final Directory dir = Directory('modules');

  await for (final FileSystemEntity entity in dir.list()) {
    if (entity is Directory) {
      final File pubspecFile = File(path.join(entity.path, 'pubspec.yaml'));
      if (pubspecFile.existsSync()) {
        pubspecFiles.add(pubspecFile);
      }
    }
  }

  return pubspecFiles;
}

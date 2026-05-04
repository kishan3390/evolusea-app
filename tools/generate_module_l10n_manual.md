# Localization ARB Generator Manual

This script is a **Dart** utility designed to generate and update **Application Resource Bundle (.arb)** files for localization within a specific Flutter module, based on a central Google Spreadsheets.

## 1. Sheet Structure

The script strictly requires the following columns in the sheet. Headers must be present and match exactly (case-insensitive for language names):

| Column Name            | Purpose                                                                               | Required? |
| :--------------------- | :------------------------------------------------------------------------------------ | :-------- |
| **`module`** | The name of the module the key belongs to (e.g., `app`, `core`, `profile`).           | Yes       |
| **`key`** | The unique identifier for the string (used as the key in the ARB file).               | Yes       |
| **`english`** | The translation for the English language (`en`).                                      | Yes       |
| **`thai`** | The translation for the Thai language (`th`).                                         | Yes       |
| **`indonesian`** | The translation for the Indonesian language (`id`).                                   | Yes       |
| **`context (optional)`** | A description for the translator, which becomes the `@key` metadata in the ARB file. | No        |
| **`link (optional)`** | An optional column (ignored by the script but useful for management).                 | No        |

---

## 2. Supported Languages

The script is hardcoded to support the following languages and their respective short codes:

| Language Name | ARB Code | File Example     |
| :------------ | :------- | :--------------- |
| `english`     | `en`     | `intl_en.arb`    |
| `thai`        | `th`     | `intl_th.arb`    |
| `indonesian`  | `id`     | `intl_id.arb`    |

---

## 3. How to Run the Script

The script requires the **module name** as a command-line argument.

### Execution

Run the script from your project's root directory:

```bash
dart run tools/generate_module_l10n.dart <module_name>
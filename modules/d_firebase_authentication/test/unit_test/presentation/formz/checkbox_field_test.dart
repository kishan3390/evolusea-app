import 'package:core/presentation/formz/fields/checkbox_field.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('required checkbox field', () {
    test('should be invalid when the field is pure', () {
      const RequiredCheckboxField requiredCheckboxField = RequiredCheckboxField.pure();
      expect(requiredCheckboxField.isValid, isFalse);
    });

    test('should be invalid when the value is false', () {
      // ignore: avoid_redundant_argument_values
      const RequiredCheckboxField requiredCheckboxField = RequiredCheckboxField.dirty(value: false);
      expect(requiredCheckboxField.isValid, isFalse);
    });

    test('should be valid when the value is true', () {
      const RequiredCheckboxField requiredCheckboxField = RequiredCheckboxField.dirty(value: true);
      expect(requiredCheckboxField.isValid, isTrue);
    });
  });

  group('optional checkbox field', () {
    test('should be valid when the field is pure', () {
      const OptionalCheckboxField optionalCheckboxField = OptionalCheckboxField.pure();
      expect(optionalCheckboxField.isValid, isTrue);
    });

    test('should be valid when the value is false', () {
      // ignore: avoid_redundant_argument_values
      const OptionalCheckboxField optionalCheckboxField = OptionalCheckboxField.dirty(value: false);
      expect(optionalCheckboxField.isValid, isTrue);
    });

    test('should be valid when the value is true', () {
      const OptionalCheckboxField optionalCheckboxField = OptionalCheckboxField.dirty(value: true);
      expect(optionalCheckboxField.isValid, isTrue);
    });
  });
}

import 'package:core/presentation/formz/fields/min_max_numeric_field.dart';
import 'package:core/presentation/formz/fields/validation_error.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('required min max numeric field', () {
    test('should have an FieldIsEmpty error when value is null', () {
      const RequiredMinMaxNumericField<int> requiredMinMaxNumericField = RequiredMinMaxNumericField<int>.dirty();
      expect(requiredMinMaxNumericField.error, const FieldIsEmpty());
    });
    test('should have an ValueMustBeGreaterThanMin error when value is lower than min', () {
      const RequiredMinMaxNumericField<int> requiredMinMaxNumericField = RequiredMinMaxNumericField<int>.dirty(
        value: 1,
        min: 2,
      );
      expect(requiredMinMaxNumericField.error, const ValueMustBeGreaterThanMin());
    });
    test('should have an ValueMustBeLesserThanMax error when value is greater than max', () {
      const RequiredMinMaxNumericField<int> requiredMinMaxNumericField = RequiredMinMaxNumericField<int>.dirty(
        value: 3,
        max: 2,
      );
      expect(requiredMinMaxNumericField.error, const ValueMustBeLesserThanMax());
    });
    test('should be valid when value is not null and is between min and max', () {
      const RequiredMinMaxNumericField<int> requiredMinMaxNumericField = RequiredMinMaxNumericField<int>.dirty(
        value: 2,
        min: 1,
        max: 3,
      );
      expect(requiredMinMaxNumericField.isValid, isTrue);
    });
  });
  group('optional min max numeric field', () {
    test('should be valid when value is null', () {
      const OptionalMinMaxNumericField<int> optionalMinMaxNumericField = OptionalMinMaxNumericField<int>.dirty();
      expect(optionalMinMaxNumericField.isValid, isTrue);
    });
    test('should have an ValueMustBeGreaterThanMin error when value is lower than min', () {
      const OptionalMinMaxNumericField<int> optionalMinMaxNumericField = OptionalMinMaxNumericField<int>.dirty(
        value: 1,
        min: 2,
      );
      expect(optionalMinMaxNumericField.error, const ValueMustBeGreaterThanMin());
    });
    test('should have an ValueMustBeLesserThanMax error when value is greater than max', () {
      const OptionalMinMaxNumericField<int> optionalMinMaxNumericField = OptionalMinMaxNumericField<int>.dirty(
        value: 3,
        max: 2,
      );
      expect(optionalMinMaxNumericField.error, const ValueMustBeLesserThanMax());
    });
    test('should be valid when value is not null and is between min and max', () {
      const OptionalMinMaxNumericField<int> optionalMinMaxNumericField = OptionalMinMaxNumericField<int>.dirty(
        value: 2,
        min: 1,
        max: 3,
      );
      expect(optionalMinMaxNumericField.isValid, isTrue);
    });
  });
}

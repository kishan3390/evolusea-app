import 'package:core/presentation/formz/fields/formz_fields.dart';
import 'package:core/presentation/formz/fields/validation_error.dart';
import 'package:flutter_test/flutter_test.dart';

class TestField extends DorFormzField<String, MockGenericFieldErrorMessages> {
  const TestField.pure({super.value}) : super.pure(isRequired: true);
  const TestField.dirty({super.value}) : super.dirty(isRequired: true);
}

class MockGenericFieldErrorMessages extends GenericDorFormzFieldErrorMessages {
  const MockGenericFieldErrorMessages();

  @override
  String getFieldIsEmptyMessage() => 'Mocked message';
}

void main() {
  test('pure field should not return an error message when the field is invalid from internal validation', () {
    const TestField testField = TestField.pure();
    expect(testField.error, const FieldIsEmpty());
    expect(testField.getValidationErrorMessage(const MockGenericFieldErrorMessages()), null);
  });

  test('dirty field should not return an error message when the field is valid', () {
    const TestField testField = TestField.dirty(value: 'a valid value');
    expect(testField.error, null);
    expect(testField.getValidationErrorMessage(const MockGenericFieldErrorMessages()), null);
  });

  test('dirty field should return an error message when the field is invalid', () {
    const TestField testField = TestField.dirty();
    expect(testField.error, const FieldIsEmpty());
    expect(testField.getValidationErrorMessage(const MockGenericFieldErrorMessages()), isNotNull);
  });
}

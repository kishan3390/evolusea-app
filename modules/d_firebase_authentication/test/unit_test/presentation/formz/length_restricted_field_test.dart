import 'package:core/presentation/formz/fields/length_restricted_field.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const int maxLength = 10;

  test('should have a ValueIsTooLong error when value exceeds maxLength', () {
    const RequiredLengthRestrictedField field = RequiredLengthRestrictedField.dirty(
      maxLength: maxLength,
      value: '12345678901',
    );
    expect(field.error, const ValueIsTooLong());
  });

  test('should be valid when value length is equal to maxLength', () {
    const RequiredLengthRestrictedField field = RequiredLengthRestrictedField.dirty(
      maxLength: maxLength,
      value: '1234567890',
    );
    expect(field.error, null);
  });

  test('should be valid when value length is lower than maxLength', () {
    const RequiredLengthRestrictedField field = RequiredLengthRestrictedField.dirty(
      maxLength: maxLength,
      value: '123456789',
    );
    expect(field.error, null);
  });
}

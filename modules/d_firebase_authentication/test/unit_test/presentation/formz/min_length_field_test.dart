import 'package:core/presentation/formz/fields/min_length_field.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const int minLength = 6;

  test('should have a ValueIsTooShort error when value is lower than minLength', () {
    const RequiredMinLengthField field = RequiredMinLengthField.dirty(minLength: minLength, value: '12345');
    expect(field.error, const ValueIsTooShort());
  });

  test('should be valid when value length is equal to minLength', () {
    const RequiredMinLengthField field = RequiredMinLengthField.dirty(minLength: minLength, value: '123456');
    expect(field.error, null);
  });

  test('should be valid when value length exceeds maxLength', () {
    const RequiredMinLengthField field = RequiredMinLengthField.dirty(minLength: minLength, value: '123456789');
    expect(field.error, null);
  });
}

import 'package:core/presentation/formz/fields/email_field.dart';
import 'package:core/presentation/formz/fields/validation_error.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('required email field', () {
    test('should have an FieldIsEmpty error when value is null', () {
      const RequiredEmailField requiredEmailField = RequiredEmailField.dirty();
      expect(requiredEmailField.error, const FieldIsEmpty());
    });
    test('should be valid when value is a valid email address', () {
      const RequiredEmailField requiredEmailField = RequiredEmailField.dirty(value: 'example@example.com');
      expect(requiredEmailField.isValid, isTrue);
    });
    test('should have an FieldIsEmpty error when value is an empty string', () {
      const RequiredEmailField requiredEmailField = RequiredEmailField.dirty(value: '');
      expect(requiredEmailField.error, const FieldIsEmpty());
    });
    test('should have an EmailIsInvalid error when value is an invalid email address', () {
      const RequiredEmailField requiredEmailField = RequiredEmailField.dirty(value: 'example.at.example.com');
      expect(requiredEmailField.error, const EmailIsInvalid());
    });
  });
  group('optional email field', () {
    test('should be valid when value is null', () {
      const OptionalEmailField optionalEmailField = OptionalEmailField.dirty();
      expect(optionalEmailField.isValid, isTrue);
    });
    test('should be valid when value is a valid email address', () {
      const OptionalEmailField optionalEmailField = OptionalEmailField.dirty(value: 'example@example.com');
      expect(optionalEmailField.isValid, isTrue);
    });
    test('should be valid when value is an empty string', () {
      const OptionalEmailField optionalEmailField = OptionalEmailField.dirty(value: '');
      expect(optionalEmailField.isValid, isTrue);
    });
    test('should have an EmailIsInvalid error when value is an invalid email address', () {
      const OptionalEmailField optionalEmailField = OptionalEmailField.dirty(value: 'example.at.example.com');
      expect(optionalEmailField.error, const EmailIsInvalid());
    });
  });
}

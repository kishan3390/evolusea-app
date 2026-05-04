import 'package:core/presentation/formz/fields/password_field.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test(
    'should have a PasswordIsTooWeak error when value does not have at least one lowercase letter, but meets all other criteria',
    () {
      final PasswordField passwordField = PasswordField.dirty(value: '1234!@#ABCD');
      expect(passwordField.error, const PasswordIsTooWeak(<PasswordRequirementMatcher>[LowercaseLetterMatcher()]));
    },
  );

  test(
    'should have a PasswordIsTooWeak error when value does not have at least one uppercase letter, but meets all other criteria',
    () {
      final PasswordField passwordField = PasswordField.dirty(value: '1234!@#abcd');
      expect(passwordField.error, const PasswordIsTooWeak(<PasswordRequirementMatcher>[UppercaseLetterMatcher()]));
    },
  );

  test(
    'should have a PasswordIsTooWeak error when value does not have at least one number, but meets all other criteria',
    () {
      final PasswordField passwordField = PasswordField.dirty(value: 'abcd!@#ABCD');
      expect(passwordField.error, const PasswordIsTooWeak(<PasswordRequirementMatcher>[NumberMatcher()]));
    },
  );

  test(
    'should have a PasswordIsTooWeak error when value does not have at least one special character, but meets all other criteria',
    () {
      final PasswordField passwordField = PasswordField.dirty(value: '1234abcdABCD');
      expect(passwordField.error, const PasswordIsTooWeak(<PasswordRequirementMatcher>[SpecialCharactersMatcher()]));
    },
  );

  test(
    'should have a PasswordIsTooWeak error when value does not have at least 8 characters, but meets all other criteria',
    () {
      final PasswordField passwordField = PasswordField.dirty(value: '1234!aB');
      expect(passwordField.error, const PasswordIsTooWeak(<PasswordRequirementMatcher>[Min8CharactersMatcher()]));
    },
  );

  test(
    'should be valid when value has at least one uppercase character, one lowercase character, one number, one special character and is 8 or more characters long',
    () {
      final PasswordField passwordField = PasswordField.dirty(value: '1234!@#ABCDabcd');
      expect(passwordField.error, null);
    },
  );
}

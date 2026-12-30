import 'package:flutter_test/flutter_test.dart';
import 'package:fmavn_app_partner/sign_in/phone_number.dart';
import 'package:fmavn_app_partner/sign_in/sign_in_problem.dart';

void main() {
  for (final typedText in [
    '0901234567',
    '901234567',
    '090 123 4567',
    '+84901234567',
    '+84 (0) 901 234 567',
    '84901234567',
  ]) {
    test('sends "$typedText" as +84901234567', () {
      final phoneDigits = normalizePhoneInput(typedText);
      expect(findPhoneProblem(phoneDigits), isNull);
      expect(convertToInternational(phoneDigits), '+84901234567');
    });
  }

  test('keeps local numbers that start with 84', () {
    expect(
      convertToInternational(normalizePhoneInput('0841234567')),
      '+84841234567',
    );
    expect(
      convertToInternational(normalizePhoneInput('841234567')),
      '+84841234567',
    );
  });

  const expectedProblemMap = {
    '': SignInProblem.phoneTooShort,
    '0': SignInProblem.phoneTooShort,
    '09123456': SignInProblem.phoneTooShort,
    '91234567': SignInProblem.phoneTooShort,
    '0212345678': SignInProblem.wrongPhoneStartAfterZero,
    '212345678': SignInProblem.wrongPhoneStart,
  };
  for (final expectedEntry in expectedProblemMap.entries) {
    test('refuses "${expectedEntry.key}"', () {
      expect(
        findPhoneProblem(normalizePhoneInput(expectedEntry.key)),
        expectedEntry.value,
      );
    });
  }

  test('drops digits that are too many', () {
    expect(normalizePhoneInput('09012345678'), '0901234567');
    expect(normalizePhoneInput('9012345678'), '901234567');
  });

  test('groups the digits', () {
    expect(formatPhoneDigits('0912'), '0912');
    expect(formatPhoneDigits('0912345678'), '0912 345 678');
    expect(formatPhoneDigits('912345678'), '912 345 678');
    expect(formatInternational('0912345678'), '+84 912 345 678');
  });
}

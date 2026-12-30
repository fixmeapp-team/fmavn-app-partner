/// Rules for Vietnamese mobile numbers. Everywhere in the app `phoneDigits`
/// means the digits as the person typed them, with or without the first 0:
/// `0912345678` or `912345678`.
library;

import 'sign_in_problem.dart';

/// A country the person can sign in from. The list is short on purpose: the
/// contract accepts Vietnamese numbers only (FMA-91).
class CountryOption {
  const CountryOption({required this.isoCode, required this.dialCode});

  final String isoCode;
  final String dialCode;

  static const CountryOption vietnam = CountryOption(
    isoCode: 'VN',
    dialCode: '+84',
  );
}

const int _subscriberLength = 9;

/// Keeps the digits of what was typed or pasted, without the country code and
/// without digits that are too many.
String normalizePhoneInput(String typedText) {
  var phoneDigits = typedText.replaceAll(RegExp('[^0-9]'), '');
  // `84` can also start a local number (084 …), so it is only a country code
  // when enough digits follow.
  if (phoneDigits.startsWith('84') &&
      phoneDigits.length >= _subscriberLength + 2) {
    phoneDigits = phoneDigits.substring(2).replaceFirst(RegExp('^0'), '');
  }
  final maximumLength = switch (phoneDigits) {
    _ when phoneDigits.startsWith('0') => _subscriberLength + 1,
    _ when phoneDigits.startsWith('84') => _subscriberLength + 2,
    _ => _subscriberLength,
  };
  return phoneDigits.length > maximumLength
      ? phoneDigits.substring(0, maximumLength)
      : phoneDigits;
}

/// Adds the spaces: `0912 345 678`, or `912 345 678` without the first 0.
String formatPhoneDigits(String phoneDigits) {
  if (!phoneDigits.startsWith('0') && phoneDigits.length <= _subscriberLength) {
    return phoneDigits.replaceAllMapped(
      RegExp(r'(\d{3})(?=\d{2})'),
      (groupMatch) => '${groupMatch[1]} ',
    );
  }
  final digitGroups = [
    for (final (groupStart, groupEnd) in [(0, 4), (4, 7), (7, null)])
      if (phoneDigits.length > groupStart)
        phoneDigits.substring(
          groupStart,
          groupEnd == null || groupEnd > phoneDigits.length ? null : groupEnd,
        ),
  ];
  return digitGroups.join(' ');
}

/// Says what is wrong with the number, or `null` when it can be sent.
SignInProblem? findPhoneProblem(String phoneDigits) {
  final subscriberDigits = _dropLeadingZero(phoneDigits);
  if (subscriberDigits.isNotEmpty &&
      !RegExp('^[35789]').hasMatch(subscriberDigits)) {
    return phoneDigits.startsWith('0')
        ? SignInProblem.wrongPhoneStartAfterZero
        : SignInProblem.wrongPhoneStart;
  }
  return subscriberDigits.length == _subscriberLength
      ? null
      : SignInProblem.phoneTooShort;
}

/// `0901234567` becomes `+84901234567`, the form the API expects.
String convertToInternational(String phoneDigits) =>
    '${CountryOption.vietnam.dialCode}${_dropLeadingZero(phoneDigits)}';

/// The number as the code step shows it: `+84 912 345 678`.
String formatInternational(String phoneDigits) =>
    '${CountryOption.vietnam.dialCode} '
    '${formatPhoneDigits(_dropLeadingZero(phoneDigits))}';

String _dropLeadingZero(String phoneDigits) =>
    phoneDigits.startsWith('0') ? phoneDigits.substring(1) : phoneDigits;

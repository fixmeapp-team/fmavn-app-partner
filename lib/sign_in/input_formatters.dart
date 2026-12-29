import 'package:flutter/services.dart';

import 'phone_number.dart';
import 'sign_in_controller.dart';
import 'sign_in_problem.dart';

/// Shows the number with spaces while it is typed or pasted.
class PhoneInputFormatter extends TextInputFormatter {
  PhoneInputFormatter(this._signInController);

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (_signInController.isBusy) return oldValue;
    final phoneDigits = normalizePhoneInput(newValue.text);
    final displayText = formatPhoneDigits(phoneDigits);
    final caretOffset = newValue.selection.end < 0
        ? newValue.text.length
        : newValue.selection.end;
    // Keep the caret behind the same digit. A removed country code is in front.
    final removedCount = _countDigits(newValue.text) - phoneDigits.length;
    final digitsBeforeCaret =
        _countDigits(newValue.text.substring(0, caretOffset)) -
        (removedCount > 1 ? removedCount : 0);
    return TextEditingValue(
      text: displayText,
      selection: TextSelection.collapsed(
        offset: _findCaretOffset(displayText, digitsBeforeCaret),
      ),
    );
  }

  final SignInController _signInController;

  static int _countDigits(String sourceText) =>
      sourceText.replaceAll(RegExp('[^0-9]'), '').length;

  static int _findCaretOffset(String displayText, int digitCount) {
    var passedDigits = 0;
    for (var charIndex = 0; charIndex < displayText.length; charIndex++) {
      if (passedDigits >= digitCount) return charIndex;
      if (displayText[charIndex] != ' ') passedDigits++;
    }
    return displayText.length;
  }
}

/// Keeps at most six digits. After a wrong code, the next digit starts a new
/// code, so nobody has to delete six digits first.
class CodeInputFormatter extends TextInputFormatter {
  CodeInputFormatter(this._signInController);

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (!_signInController.acceptsCode) return oldValue;
    var codeDigits = newValue.text.replaceAll(RegExp('[^0-9]'), '');
    final wrongCode = oldValue.text;
    if (_signInController.currentProblem == SignInProblem.wrongCode &&
        codeDigits.length > wrongCode.length &&
        codeDigits.startsWith(wrongCode)) {
      codeDigits = codeDigits.substring(wrongCode.length);
    }
    if (codeDigits.length > SignInController.codeLength) {
      codeDigits = codeDigits.substring(0, SignInController.codeLength);
    }
    return TextEditingValue(
      text: codeDigits,
      selection: TextSelection.collapsed(offset: codeDigits.length),
    );
  }

  final SignInController _signInController;
}

import 'dart:async';

import 'package:flutter/semantics.dart';
import 'package:material_ui/material_ui.dart';

import '../app_theme/color_tokens.dart';
import '../l10n/generated/app_texts.dart';
import '../shared_widgets/app_button.dart';
import 'input_formatters.dart';
import 'phone_number.dart';
import 'phone_step.dart';
import 'problem_message.dart';
import 'sign_in_controller.dart';
import 'sign_in_problem.dart';

/// Step 2: the code from the SMS.
class CodeStep extends StatelessWidget {
  const CodeStep({
    required this.signInController,
    required this.codeText,
    required this.codeFocus,
    super.key,
  });

  final SignInController signInController;
  final TextEditingController codeText;
  final FocusNode codeFocus;

  @override
  Widget build(BuildContext context) {
    final appTexts = AppTexts.of(context);
    final colorTokens = ColorTokens.of(context);
    return Column(
      children: [
        Semantics(
          header: true,
          child: Text(
            appTexts.codeTitle,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 24,
              height: 34 / 24,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.48,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text.rich(
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 15,
            height: 23 / 15,
            color: colorTokens.secondaryText,
          ),
          TextSpan(
            children: [
              TextSpan(text: '${appTexts.codeSentTo}\n'),
              TextSpan(
                text: formatInternational(signInController.phoneDigits),
                style: TextStyle(
                  color: colorTokens.primaryText,
                  fontWeight: FontWeight.w600,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        _CodeField(
          signInController: signInController,
          codeText: codeText,
          codeFocus: codeFocus,
        ),
        if (signInController.currentProblem != null)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: ProblemMessage(
              signInController: signInController,
              isCentered: true,
            ),
          ),
        const SizedBox(height: 8),
        ExcludeSemantics(
          child: Text(
            appTexts.codeHelp,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13,
              height: 18 / 13,
              color: colorTokens.secondaryText,
            ),
          ),
        ),
        const SizedBox(height: 8),
        ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 44),
          child: Center(child: _NextAction(signInController: signInController)),
        ),
      ],
    );
  }
}

/// Six boxes, with one invisible text field over them. One field is what screen
/// readers, pasting and the codes offered by the phone work with.
class _CodeField extends StatelessWidget {
  const _CodeField({
    required this.signInController,
    required this.codeText,
    required this.codeFocus,
  });

  final SignInController signInController;
  final TextEditingController codeText;
  final FocusNode codeFocus;

  @override
  Widget build(BuildContext context) {
    final appTexts = AppTexts.of(context);
    final hasProblem = signInController.currentProblem != null;
    return SizedBox(
      width: 342,
      height: 60,
      child: Stack(
        fit: StackFit.expand,
        children: [
          ExcludeSemantics(
            child: ListenableBuilder(
              listenable: Listenable.merge([codeText, codeFocus]),
              builder: (context, _) => Row(
                spacing: 8,
                children: [
                  for (
                    var digitIndex = 0;
                    digitIndex < SignInController.codeLength;
                    digitIndex++
                  )
                    Expanded(
                      child: _DigitBox(
                        digitText: digitIndex < codeText.text.length
                            ? codeText.text[digitIndex]
                            : '',
                        hasProblem: hasProblem,
                        isNext:
                            codeFocus.hasFocus &&
                            digitIndex == codeText.text.length,
                      ),
                    ),
                ],
              ),
            ),
          ),
          Semantics(
            label: appTexts.codeTitle,
            hint: appTexts.codeHelp,
            validationResult: hasProblem
                ? SemanticsValidationResult.invalid
                : SemanticsValidationResult.none,
            child: TextField(
              controller: codeText,
              focusNode: codeFocus,
              autofocus: true,
              expands: true,
              maxLines: null,
              keyboardType: TextInputType.number,
              autofillHints: const [AutofillHints.oneTimeCode],
              inputFormatters: [CodeInputFormatter(signInController)],
              onChanged: (codeDigits) =>
                  unawaited(signInController.updateCode(codeDigits)),
              // The caret is invisible, so it always stays behind the last digit.
              onTap: () => codeText.selection = TextSelection.collapsed(
                offset: codeText.text.length,
              ),
              showCursor: false,
              scrollPadding: const EdgeInsets.only(bottom: 120),
              style: const TextStyle(color: Color(0x00000000), fontSize: 26),
              decoration: const InputDecoration(
                border: InputBorder.none,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DigitBox extends StatelessWidget {
  const _DigitBox({
    required this.digitText,
    required this.hasProblem,
    required this.isNext,
  });

  final String digitText;
  final bool hasProblem;
  final bool isNext;

  @override
  Widget build(BuildContext context) {
    final colorTokens = ColorTokens.of(context);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colorTokens.fieldBackground,
        borderRadius: BorderRadius.circular(14),
        border: buildFieldBorder(
          colorTokens,
          hasProblem: hasProblem,
          hasFocus: isNext,
        ),
      ),
      child: Center(
        child: MediaQuery.withClampedTextScaling(
          maxScaleFactor: 1.4,
          child: Text(
            digitText,
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w600,
              fontFeatures: [FontFeature.tabularFigures()],
            ),
          ),
        ),
      ),
    );
  }
}

/// Under the code: checking, the countdown, or what the person can do now.
class _NextAction extends StatelessWidget {
  const _NextAction({required this.signInController});

  final SignInController signInController;

  @override
  Widget build(BuildContext context) {
    final appTexts = AppTexts.of(context);
    final currentProblem = signInController.currentProblem;
    if (signInController.isBusy) {
      return Semantics(
        liveRegion: true,
        child: _buildNote(
          context,
          signInController.codeDigits.isEmpty
              ? appTexts.sendingCode
              : appTexts.checkingCode,
        ),
      );
    }
    // These two messages already say what to do.
    if (currentProblem == SignInProblem.accountDisabled ||
        currentProblem == SignInProblem.tooManyRequests) {
      return const SizedBox.shrink();
    }
    final hasUncheckedCode =
        signInController.codeDigits.length == SignInController.codeLength &&
        (currentProblem == null ||
            currentProblem == SignInProblem.connectionLost);
    if (hasUncheckedCode) {
      return _buildAction(
        context,
        appTexts.tryAgain,
        signInController.verifyCode,
      );
    }
    if (signInController.resendWait > Duration.zero) {
      return _buildNote(
        context,
        appTexts.resendCountdown(formatWaitTime(signInController.resendWait)),
      );
    }
    return _buildAction(
      context,
      currentProblem?.endsCode ?? false
          ? appTexts.sendNewCode
          : appTexts.resendCode,
      signInController.resendCode,
    );
  }

  Widget _buildNote(BuildContext context, String noteText) => Text(
    noteText,
    textAlign: TextAlign.center,
    style: TextStyle(
      fontSize: 15,
      color: ColorTokens.of(context).secondaryText,
      fontFeatures: const [FontFeature.tabularFigures()],
    ),
  );

  Widget _buildAction(
    BuildContext context,
    String actionText,
    VoidCallback onPressed,
  ) => AppButton(
    onPressed: onPressed,
    foregroundColor: ColorTokens.of(context).linkText,
    contentPadding: const EdgeInsets.symmetric(horizontal: 16),
    textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
    child: Text(actionText),
  );
}

import 'package:material_ui/material_ui.dart';

import '../app_shell/app_brand.dart';
import '../app_theme/color_tokens.dart';
import '../l10n/generated/app_texts.dart';
import '../shared_widgets/shape_drawing.dart';
import 'sign_in_controller.dart';
import 'sign_in_problem.dart';

/// `0:42`, or `59:07` for the hourly limit.
String formatWaitTime(Duration waitTime) {
  // Rounded up, so that it never says 0:00 while waiting.
  final waitSeconds = (waitTime.inMilliseconds / 1000).ceil();
  final secondText = '${waitSeconds % 60}'.padLeft(2, '0');
  return '${waitSeconds ~/ 60}:$secondText';
}

/// Says under a field what went wrong and what to do next.
class ProblemMessage extends StatelessWidget {
  const ProblemMessage({
    required this.signInController,
    this.isCentered = false,
    super.key,
  });

  final SignInController signInController;
  final bool isCentered;

  @override
  Widget build(BuildContext context) {
    final signInProblem = signInController.currentProblem;
    if (signInProblem == null) return const SizedBox.shrink();
    final errorColor = ColorTokens.of(context).errorText;
    final isCounting = signInProblem == SignInProblem.tooManyRequests;
    return Semantics(
      container: true,
      // A countdown would be read out again every second.
      liveRegion: !isCounting,
      child: Row(
        mainAxisAlignment: isCentered
            ? MainAxisAlignment.center
            : MainAxisAlignment.start,
        spacing: 6,
        children: [
          if (AppBrand.showsErrorSign)
            LineIconView(
              LineIcon.warningSign,
              iconSize: 18,
              iconColor: errorColor,
            ),
          Flexible(
            child: Text(
              describeProblem(
                AppTexts.of(context),
                signInProblem,
                signInController.retryWait,
              ),
              textAlign: isCentered ? TextAlign.center : TextAlign.start,
              style: TextStyle(
                fontSize: 14,
                height: 20 / 14,
                fontWeight: FontWeight.w600,
                color: errorColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

String describeProblem(
  AppTexts appTexts,
  SignInProblem signInProblem,
  Duration retryWait,
) => switch (signInProblem) {
  SignInProblem.phoneTooShort => appTexts.problemPhoneTooShort,
  SignInProblem.wrongPhoneStart => appTexts.problemPhoneStart,
  SignInProblem.wrongPhoneStartAfterZero => appTexts.problemPhoneStartAfterZero,
  SignInProblem.phoneRefused => appTexts.problemPhoneRefused,
  SignInProblem.wrongCode => appTexts.problemWrongCode,
  SignInProblem.codeExpired => appTexts.problemCodeExpired,
  SignInProblem.tooManyWrongCodes => appTexts.problemTooManyWrongCodes,
  SignInProblem.tooManyRequests => appTexts.problemTooManyRequests(
    formatWaitTime(retryWait),
  ),
  SignInProblem.accountDisabled => appTexts.problemAccountDisabled,
  SignInProblem.connectionLost => appTexts.problemConnectionLost,
};

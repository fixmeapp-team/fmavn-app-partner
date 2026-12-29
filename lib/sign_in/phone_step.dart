import 'dart:async';

import 'package:flutter/semantics.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../app_language/language_controller.dart';
import '../app_shell/app_config.dart';
import '../app_theme/color_tokens.dart';
import '../l10n/generated/app_texts.dart';
import '../shared_widgets/app_button.dart';
import '../shared_widgets/language_sheet.dart';
import '../shared_widgets/shape_drawing.dart';
import 'input_formatters.dart';
import 'phone_number.dart';
import 'problem_message.dart';
import 'sign_in_controller.dart';
import 'sign_in_problem.dart';

/// Step 1: the phone number.
class PhoneStep extends StatelessWidget {
  const PhoneStep({
    required this.signInController,
    required this.languageController,
    required this.phoneText,
    required this.phoneFocus,
    required this.isKeyboardOpen,
    super.key,
  });

  final SignInController signInController;
  final LanguageController languageController;
  final TextEditingController phoneText;
  final FocusNode phoneFocus;

  /// The on-screen keyboard leaves no room for the language choice.
  final bool isKeyboardOpen;

  @override
  Widget build(BuildContext context) {
    final appTexts = AppTexts.of(context);
    final colorTokens = ColorTokens.of(context);
    final helpStyle = TextStyle(
      fontSize: 13,
      height: 19 / 13,
      color: colorTokens.secondaryText,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Semantics(
          header: true,
          child: Text(
            appTexts.loginTitle,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 28,
              height: 38 / 28,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.56,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          appTexts.audienceText,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 15,
            height: 23 / 15,
            color: colorTokens.secondaryText,
          ),
        ),
        const SizedBox(height: 42),
        // The field itself has this label for screen readers.
        ExcludeSemantics(
          child: Text(
            appTexts.phoneLabel,
            style: const TextStyle(
              fontSize: 15,
              height: 22 / 15,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(height: 8),
        _PhoneField(
          signInController: signInController,
          phoneText: phoneText,
          phoneFocus: phoneFocus,
        ),
        if (signInController.currentProblem != null)
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: ProblemMessage(signInController: signInController),
          ),
        const SizedBox(height: 8),
        ExcludeSemantics(child: Text(appTexts.phoneHelp, style: helpStyle)),
        const SizedBox(height: 16),
        AppButton(
          onPressed: signInController.requestCode,
          backgroundColor: colorTokens.buttonBackground,
          foregroundColor: colorTokens.buttonText,
          minimumHeight: 56,
          cornerRadius: 14,
          textStyle: const TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
          child: Text(_describeAction(appTexts), textAlign: TextAlign.center),
        ),
        const SizedBox(height: 14),
        _LegalNotice(noticeStyle: helpStyle.copyWith(height: 20 / 13)),
        if (!isKeyboardOpen) ...[
          const SizedBox(height: 4),
          Center(child: _LanguageButton(languageController)),
        ],
      ],
    );
  }

  String _describeAction(AppTexts appTexts) {
    if (signInController.isBusy) return appTexts.sendingCode;
    return signInController.currentProblem == SignInProblem.connectionLost
        ? appTexts.tryAgain
        : appTexts.requestCode;
  }
}

/// The link at the bottom of step 1 that opens the other app.
class OtherAppLink extends StatelessWidget {
  const OtherAppLink({super.key});

  @override
  Widget build(BuildContext context) {
    final appTexts = AppTexts.of(context);
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(
          '${appTexts.otherAppQuestion} ',
          style: TextStyle(
            fontSize: 14,
            color: ColorTokens.of(context).secondaryText,
          ),
        ),
        AppButton(
          onPressed: _createOpener(AppConfig.otherAppAddress),
          contentPadding: EdgeInsets.zero,
          textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          child: Text(appTexts.otherAppLink),
        ),
      ],
    );
  }
}

VoidCallback? _createOpener(String webAddress) {
  if (webAddress.isEmpty) return null;
  return () => unawaited(
    launchUrl(Uri.parse(webAddress), mode: LaunchMode.externalApplication),
  );
}

/// Country code and number in one field.
class _PhoneField extends StatelessWidget {
  const _PhoneField({
    required this.signInController,
    required this.phoneText,
    required this.phoneFocus,
  });

  final SignInController signInController;
  final TextEditingController phoneText;
  final FocusNode phoneFocus;

  @override
  Widget build(BuildContext context) {
    final appTexts = AppTexts.of(context);
    final colorTokens = ColorTokens.of(context);
    final currentProblem = signInController.currentProblem;
    // The field has a fixed width, so its text cannot double in size.
    return MediaQuery.withClampedTextScaling(
      maxScaleFactor: 1.2,
      child: ListenableBuilder(
        listenable: phoneFocus,
        builder: (context, fieldContent) => DecoratedBox(
          decoration: BoxDecoration(
            color: colorTokens.fieldBackground,
            borderRadius: BorderRadius.circular(14),
            border: buildFieldBorder(
              colorTokens,
              hasProblem: currentProblem != null,
              hasFocus: phoneFocus.hasFocus,
            ),
          ),
          child: fieldContent,
        ),
        child: SizedBox(
          height: 58,
          child: LayoutBuilder(
            builder: (context, fieldSize) => Row(
              children: [
                const SizedBox(width: 16),
                Semantics(
                  label: appTexts.countryLabel,
                  excludeSemantics: true,
                  child: Text(
                    '${CountryOption.vietnam.isoCode} '
                    '${CountryOption.vietnam.dialCode}',
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                      fontFeatures: [FontFeature.tabularFigures()],
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  width: 1,
                  height: 28,
                  color: colorTokens.fieldBorder.withValues(alpha: 0.6),
                ),
                Expanded(
                  child: Semantics(
                    label: appTexts.phoneLabel,
                    hint: appTexts.phoneHelp,
                    validationResult: currentProblem == null
                        ? SemanticsValidationResult.none
                        : SemanticsValidationResult.invalid,
                    child: TextField(
                      controller: phoneText,
                      focusNode: phoneFocus,
                      keyboardType: TextInputType.phone,
                      textInputAction: TextInputAction.done,
                      autofillHints: const [AutofillHints.telephoneNumber],
                      inputFormatters: [PhoneInputFormatter(signInController)],
                      onChanged: (displayText) => signInController.updatePhone(
                        normalizePhoneInput(displayText),
                      ),
                      // Not `onSubmitted`, which also takes the focus away, so
                      // that a wrong number can be corrected at once.
                      onEditingComplete: () =>
                          unawaited(signInController.requestCode()),
                      // Keeps the button in view above the keyboard.
                      scrollPadding: const EdgeInsets.only(bottom: 150),
                      style: TextStyle(
                        fontSize: fieldSize.maxWidth < 320 ? 18 : 20,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.2,
                        fontFeatures: const [FontFeature.tabularFigures()],
                        color: colorTokens.primaryText,
                      ),
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.only(left: 14),
                        hintText: '912 345 678',
                        hintStyle: TextStyle(
                          color: colorTokens.primaryText.withValues(alpha: 0.7),
                        ),
                      ),
                    ),
                  ),
                ),
                if (signInController.phoneDigits.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(right: 4),
                    child: AppButton(
                      semanticLabel: appTexts.clearPhone,
                      onPressed: _clearPhone,
                      contentPadding: EdgeInsets.zero,
                      child: LineIconView(
                        LineIcon.clearCross,
                        iconSize: 20,
                        iconColor: colorTokens.secondaryText,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _clearPhone() {
    if (signInController.isBusy) return;
    phoneText.clear();
    signInController.updatePhone('');
    phoneFocus.requestFocus();
  }
}

/// Border of a field: thicker while typing or when something is wrong.
Border buildFieldBorder(
  ColorTokens colorTokens, {
  required bool hasProblem,
  required bool hasFocus,
}) {
  if (hasProblem) return Border.all(color: colorTokens.errorText, width: 2);
  return hasFocus
      ? Border.all(color: colorTokens.focusBorder, width: 2)
      : Border.all(color: colorTokens.fieldBorder);
}

class _LegalNotice extends StatelessWidget {
  const _LegalNotice({required this.noticeStyle});

  final TextStyle noticeStyle;

  @override
  Widget build(BuildContext context) {
    final appTexts = AppTexts.of(context);
    return Text.rich(
      textAlign: TextAlign.center,
      style: noticeStyle,
      TextSpan(
        children: [
          TextSpan(text: appTexts.legalStart),
          _buildLink(context, appTexts.termsLink, AppConfig.termsAddress),
          TextSpan(text: appTexts.legalMiddle),
          _buildLink(context, appTexts.privacyLink, AppConfig.privacyAddress),
          TextSpan(text: appTexts.legalEnd),
        ],
      ),
    );
  }

  /// A widget inside the sentence, because the keyboard cannot reach a link
  /// that is only text.
  InlineSpan _buildLink(
    BuildContext context,
    String linkText,
    String webAddress,
  ) {
    final linkStyle = noticeStyle.copyWith(
      color: ColorTokens.of(context).linkText,
      fontWeight: FontWeight.w600,
    );
    final openAddress = _createOpener(webAddress);
    if (openAddress == null) return TextSpan(text: linkText, style: linkStyle);
    return WidgetSpan(
      alignment: PlaceholderAlignment.baseline,
      baseline: TextBaseline.alphabetic,
      child: Semantics(
        link: true,
        child: InkWell(
          onTap: openAddress,
          child: Text(linkText, style: linkStyle),
        ),
      ),
    );
  }
}

class _LanguageButton extends StatefulWidget {
  const _LanguageButton(this.languageController);

  final LanguageController languageController;

  @override
  State<_LanguageButton> createState() => _LanguageButtonState();
}

class _LanguageButtonState extends State<_LanguageButton> {
  final FocusNode _buttonFocus = FocusNode();

  @override
  void dispose() {
    _buttonFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppButton(
      onPressed: () => unawaited(_openList()),
      focusNode: _buttonFocus,
      textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 9,
        children: [
          LineIconView(
            LineIcon.languageSign,
            iconSize: 20,
            iconColor: ColorTokens.of(context).primaryText,
          ),
          Flexible(
            child: Text(widget.languageController.currentLanguage.displayName),
          ),
        ],
      ),
    );
  }

  Future<void> _openList() async {
    await showLanguageSheet(context, widget.languageController);
    // Somebody who works with the keyboard goes on where they were. With touch
    // there is no focus to show.
    if (mounted &&
        FocusManager.instance.highlightMode == FocusHighlightMode.traditional) {
      _buttonFocus.requestFocus();
    }
  }
}

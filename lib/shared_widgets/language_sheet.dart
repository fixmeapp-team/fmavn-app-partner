import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../app_language/language_controller.dart';
import '../app_language/language_option.dart';
import '../app_theme/color_tokens.dart';
import '../app_theme/font_loader.dart';
import '../l10n/generated/app_texts.dart';
import 'app_button.dart';
import 'shape_drawing.dart';
import 'window_layout.dart';

/// Lets the person choose the language of the app: from the bottom of a phone,
/// or in the middle of a wide window.
Future<void> showLanguageSheet(
  BuildContext context,
  LanguageController languageController,
) async {
  // The list shows 日本語 whatever the current language is.
  unawaited(loadJapaneseFont());
  final colorTokens = ColorTokens.of(context);
  final languageList = LanguageList(
    currentLanguage: languageController.currentLanguage,
  );
  final chosenLanguage = isWideWindow(context)
      ? await showDialog<LanguageOption>(
          context: context,
          barrierColor: colorTokens.sheetScrim,
          barrierLabel: AppTexts.of(context).closeSheet,
          builder: (_) => Dialog(
            backgroundColor: colorTokens.pageBackground,
            elevation: 0,
            clipBehavior: Clip.antiAlias,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.all(_sheetRadius),
            ),
            child: SizedBox(width: contentColumnWidth, child: languageList),
          ),
        )
      : await showModalBottomSheet<LanguageOption>(
          context: context,
          isScrollControlled: true,
          backgroundColor: colorTokens.pageBackground,
          barrierColor: colorTokens.sheetScrim,
          barrierLabel: AppTexts.of(context).closeSheet,
          elevation: 0,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: _sheetRadius),
          ),
          builder: (_) => languageList,
        );
  if (chosenLanguage != null) {
    await languageController.chooseLanguage(chosenLanguage);
  }
}

const Radius _sheetRadius = Radius.circular(22);

class LanguageList extends StatelessWidget {
  const LanguageList({required this.currentLanguage, super.key});

  final LanguageOption currentLanguage;

  @override
  Widget build(BuildContext context) {
    final appTexts = AppTexts.of(context);
    final colorTokens = ColorTokens.of(context);
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(12, 14, 12, isWideWindow(context) ? 14 : 34),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 12, bottom: 6),
            child: Row(
              children: [
                Expanded(
                  child: Semantics(
                    header: true,
                    child: Text(
                      appTexts.chooseLanguage,
                      style: TextStyle(
                        fontSize: 20,
                        height: 30 / 20,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.2,
                        color: colorTokens.primaryText,
                      ),
                    ),
                  ),
                ),
                AppButton(
                  semanticLabel: appTexts.closeSheet,
                  onPressed: () => Navigator.pop(context),
                  contentPadding: EdgeInsets.zero,
                  child: LineIconView(
                    LineIcon.closeCross,
                    iconSize: 20,
                    iconColor: colorTokens.primaryText,
                  ),
                ),
              ],
            ),
          ),
          for (final languageOption in LanguageOption.values)
            _LanguageRow(
              languageOption: languageOption,
              isCurrent: languageOption == currentLanguage,
            ),
        ],
      ),
    );
  }
}

class _LanguageRow extends StatelessWidget {
  const _LanguageRow({required this.languageOption, required this.isCurrent});

  final LanguageOption languageOption;
  final bool isCurrent;

  @override
  Widget build(BuildContext context) {
    final colorTokens = ColorTokens.of(context);
    return Semantics(
      selected: isCurrent,
      child: AppButton(
        onPressed: () => Navigator.pop(context, languageOption),
        backgroundColor: isCurrent ? colorTokens.selectedRow : null,
        minimumHeight: 54,
        contentPadding: const EdgeInsets.symmetric(horizontal: 12),
        textStyle: TextStyle(
          fontSize: 16,
          fontWeight: isCurrent ? FontWeight.w600 : FontWeight.w400,
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                languageOption.displayName,
                locale: languageOption.appLocale,
              ),
            ),
            if (isCurrent)
              LineIconView(
                LineIcon.checkMark,
                iconSize: 20,
                iconColor: colorTokens.linkText,
              ),
          ],
        ),
      ),
    );
  }
}

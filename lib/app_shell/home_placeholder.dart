import 'package:material_ui/material_ui.dart';

import '../app_theme/color_tokens.dart';
import '../l10n/generated/app_texts.dart';

/// Stands in for the home screen until it is designed.
class HomePlaceholder extends StatelessWidget {
  const HomePlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    final appTexts = AppTexts.of(context);
    final colorTokens = ColorTokens.of(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: colorTokens.topbarBackground,
        foregroundColor: colorTokens.primaryText,
        centerTitle: true,
        title: Text(appTexts.appTitle),
      ),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text(
              appTexts.homePlaceholder,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 15, color: colorTokens.secondaryText),
            ),
          ),
        ),
      ),
    );
  }
}

import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../app_language/language_controller.dart';
import '../user_session/session_controller.dart';
import 'code_step.dart';
import 'phone_step.dart';
import 'sign_in_api.dart';
import 'sign_in_controller.dart';
import 'sign_in_topbar.dart';
import 'step_layout.dart';
import 'success_step.dart';

/// Signing in: phone number, code, and a short success screen.
class SignInScreen extends StatefulWidget {
  const SignInScreen({
    required this.signInApi,
    required this.sessionController,
    required this.languageController,
    this.readClock = DateTime.now,
    super.key,
  });

  /// How long the success screen stays.
  static const Duration successDuration = Duration(milliseconds: 1500);

  final SignInApi signInApi;
  final SessionController sessionController;
  final LanguageController languageController;
  final DateTime Function() readClock;

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  late final SignInController _signInController = SignInController(
    signInApi: widget.signInApi,
    keepSession: widget.sessionController.keepTokens,
    readClock: widget.readClock,
  );
  final TextEditingController _phoneText = TextEditingController();
  final TextEditingController _codeText = TextEditingController();
  final FocusNode _phoneFocus = FocusNode();
  final FocusNode _codeFocus = FocusNode();
  SignInStep _shownStep = SignInStep.phoneNumber;
  Timer? _successTimer;

  @override
  void initState() {
    super.initState();
    _signInController.addListener(_followController);
  }

  @override
  void dispose() {
    _successTimer?.cancel();
    _signInController.dispose();
    _phoneText.dispose();
    _codeText.dispose();
    _phoneFocus.dispose();
    _codeFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Read here, because the Scaffold hides the keyboard from what is in it.
    final isKeyboardOpen = MediaQuery.viewInsetsOf(context).bottom > 0;
    return ListenableBuilder(
      listenable: _signInController,
      builder: (context, _) {
        final currentStep = _signInController.currentStep;
        final isCodeStep = currentStep == SignInStep.smsCode;
        return PopScope(
          // The back gesture of the phone does what the back button does.
          canPop: !isCodeStep,
          onPopInvokedWithResult: (didPop, _) {
            if (!didPop) _signInController.returnToPhone();
          },
          child: Scaffold(
            body: currentStep == SignInStep.signedIn
                ? const SuccessStep()
                : Column(
                    children: [
                      SignInTopbar(
                        onBack: isCodeStep
                            ? _signInController.returnToPhone
                            : null,
                      ),
                      Expanded(
                        child: isCodeStep
                            ? _buildCodeStep(isKeyboardOpen)
                            : _buildPhoneStep(isKeyboardOpen),
                      ),
                    ],
                  ),
          ),
        );
      },
    );
  }

  Widget _buildPhoneStep(bool isKeyboardOpen) => StepLayout(
    contentTop: 224,
    isKeyboardOpen: isKeyboardOpen,
    bottomContent: isKeyboardOpen ? null : const OtherAppLink(),
    stepContent: PhoneStep(
      signInController: _signInController,
      languageController: widget.languageController,
      phoneText: _phoneText,
      phoneFocus: _phoneFocus,
      isKeyboardOpen: isKeyboardOpen,
    ),
  );

  Widget _buildCodeStep(bool isKeyboardOpen) => StepLayout(
    contentTop: 266,
    isKeyboardOpen: isKeyboardOpen,
    stepContent: CodeStep(
      signInController: _signInController,
      codeText: _codeText,
      codeFocus: _codeFocus,
    ),
  );

  void _followController() {
    // A new code or a step back empties the code field.
    if (_signInController.codeDigits.isEmpty) _codeText.clear();
    final currentStep = _signInController.currentStep;
    final shownStep = _shownStep;
    _shownStep = currentStep;
    if (currentStep == shownStep) return;
    if (currentStep == SignInStep.phoneNumber) _phoneFocus.requestFocus();
    if (currentStep == SignInStep.signedIn) {
      FocusManager.instance.primaryFocus?.unfocus();
      _successTimer = Timer(
        SignInScreen.successDuration,
        widget.sessionController.openHome,
      );
    }
  }
}

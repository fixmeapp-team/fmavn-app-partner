import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:fmavn_api_client/fmavn_api_client.dart';

import 'phone_number.dart';
import 'sign_in_api.dart';
import 'sign_in_problem.dart';

enum SignInStep { phoneNumber, smsCode, signedIn }

/// The state of the sign-in screens, without any layout.
class SignInController extends ChangeNotifier {
  SignInController({
    required this._signInApi,
    required this._keepSession,
    this._readClock = DateTime.now,
  });

  static const int codeLength = 6;

  SignInStep get currentStep => _currentStep;
  SignInProblem? get currentProblem => _currentProblem;
  bool get isBusy => _isBusy;
  String get phoneDigits => _phoneDigits;
  String get codeDigits => _codeDigits;

  /// Time until a new code may be requested; zero when it may be now.
  Duration get resendWait => _measureWait(_resendTime);

  /// Time until the API accepts requests again; zero when it does.
  Duration get retryWait => _measureWait(_retryTime);

  /// Whether typing in the code field changes anything.
  bool get acceptsCode => !_isBusy && !(_currentProblem?.endsCode ?? false);

  void updatePhone(String phoneDigits) {
    if (_isBusy || phoneDigits == _phoneDigits) return;
    _phoneDigits = phoneDigits;
    _currentProblem = null;
    _retryTime = null;
    notifyListeners();
  }

  Future<void> requestCode() async {
    if (_isBusy || retryWait > Duration.zero) return;
    final phoneProblem = findPhoneProblem(_phoneDigits);
    if (phoneProblem != null) {
      _currentProblem = phoneProblem;
      notifyListeners();
      return;
    }
    // After "back" with the same number, the code that was sent still works.
    // Asking again now would only be refused.
    if (convertToInternational(_phoneDigits) == _requestedNumber &&
        resendWait > Duration.zero) {
      _openCodeStep();
      return;
    }
    await _sendCode();
  }

  Future<void> resendCode() async {
    if (_isBusy ||
        resendWait > Duration.zero ||
        retryWait > Duration.zero ||
        _currentProblem == SignInProblem.accountDisabled) {
      return;
    }
    await _sendCode();
  }

  /// Sends the code by itself when the last digit is typed.
  Future<void> updateCode(String codeDigits) async {
    if (!acceptsCode || codeDigits == _codeDigits) return;
    _codeDigits = codeDigits;
    if (_currentProblem != SignInProblem.tooManyRequests) {
      _currentProblem = null;
    }
    notifyListeners();
    if (codeDigits.length == codeLength) await verifyCode();
  }

  Future<void> verifyCode() async {
    if (!acceptsCode ||
        _codeDigits.length != codeLength ||
        retryWait > Duration.zero) {
      return;
    }
    await _runRequest(() async {
      final signInResult = await _signInApi.verifyCode(
        _requestedNumber!,
        _codeDigits,
      );
      await _keepSession(signInResult);
      _currentStep = SignInStep.signedIn;
      _codeDigits = '';
    });
  }

  void returnToPhone() {
    if (_isBusy) return;
    _currentStep = SignInStep.phoneNumber;
    _codeDigits = '';
    // The code is used up, so the same number needs a new one.
    if (_currentProblem?.endsCode ?? false) _requestedNumber = null;
    _currentProblem = null;
    notifyListeners();
  }

  @override
  void dispose() {
    _isDisposed = true;
    _countdownTimer?.cancel();
    super.dispose();
  }

  final SignInApi _signInApi;
  final Future<void> Function(SignInResult signInResult) _keepSession;
  final DateTime Function() _readClock;

  SignInStep _currentStep = SignInStep.phoneNumber;
  SignInProblem? _currentProblem;
  bool _isBusy = false;
  bool _isDisposed = false;
  String _phoneDigits = '';
  String _codeDigits = '';

  /// The number the last code was sent to, in E.164.
  String? _requestedNumber;
  DateTime? _resendTime;
  DateTime? _retryTime;
  Timer? _countdownTimer;

  Future<void> _sendCode() {
    return _runRequest(() async {
      final phoneNumber = convertToInternational(_phoneDigits);
      final resendDelay = await _signInApi.requestCode(phoneNumber);
      _requestedNumber = phoneNumber;
      _resendTime = _readClock().add(resendDelay);
      _currentStep = SignInStep.smsCode;
      _codeDigits = '';
    });
  }

  void _openCodeStep() {
    _currentStep = SignInStep.smsCode;
    _codeDigits = '';
    _currentProblem = null;
    notifyListeners();
  }

  Future<void> _runRequest(Future<void> Function() sendRequest) async {
    _isBusy = true;
    _currentProblem = null;
    notifyListeners();
    try {
      await sendRequest();
    } on SignInFailure catch (signInFailure) {
      _currentProblem = signInFailure.signInProblem;
      final retryDelay = signInFailure.retryDelay;
      if (retryDelay != null) _retryTime = _readClock().add(retryDelay);
    }
    _isBusy = false;
    if (_isDisposed) return;
    _startCountdown();
    notifyListeners();
  }

  /// Repaints the waiting time every second. The time itself comes from the
  /// clock, so it is right after the app was in the background.
  void _startCountdown() {
    _countdownTimer?.cancel();
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (
      runningTimer,
    ) {
      if (retryWait == Duration.zero) {
        _retryTime = null;
        if (_currentProblem == SignInProblem.tooManyRequests) {
          _currentProblem = null;
        }
        if (resendWait == Duration.zero) runningTimer.cancel();
      }
      notifyListeners();
    });
  }

  Duration _measureWait(DateTime? endTime) {
    if (endTime == null) return Duration.zero;
    final remainingTime = endTime.difference(_readClock());
    return remainingTime.isNegative ? Duration.zero : remainingTime;
  }
}

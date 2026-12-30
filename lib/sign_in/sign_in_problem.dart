/// Everything that can go wrong while signing in, one value per message.
enum SignInProblem {
  phoneTooShort,
  wrongPhoneStart,
  wrongPhoneStartAfterZero,
  phoneRefused,
  wrongCode,
  codeExpired,
  tooManyWrongCodes,
  tooManyRequests,
  accountDisabled,
  connectionLost;

  /// The code that was sent can no longer be used, whatever the person types.
  bool get endsCode => switch (this) {
    codeExpired || tooManyWrongCodes || accountDisabled => true,
    _ => false,
  };
}

/// Thrown by `SignInApi` when the API refuses a request or cannot be reached.
class SignInFailure implements Exception {
  const SignInFailure(this.signInProblem, {this.retryDelay});

  final SignInProblem signInProblem;

  /// How long to wait, only for [SignInProblem.tooManyRequests].
  final Duration? retryDelay;
}

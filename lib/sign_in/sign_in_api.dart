import 'package:dio/dio.dart';
import 'package:fmavn_api_client/fmavn_api_client.dart';
import 'package:http_parser/http_parser.dart';

import '../app_shell/app_brand.dart';
import 'sign_in_problem.dart';

/// The two sign-in calls, with every refusal turned into a [SignInFailure].
class SignInApi {
  SignInApi(this._identityApi, {this.readClock = DateTime.now});

  final DateTime Function() readClock;

  /// Asks for an SMS code. Returns how long to wait before asking again.
  Future<Duration> requestCode(String phoneNumber) async {
    try {
      final apiAnswer = await _identityApi.requestOtp(
        otpRequest: OtpRequest(
          (requestBuilder) => requestBuilder
            ..phoneNumber = phoneNumber
            ..app = AppBrand.clientApp,
        ),
      );
      final resendDelay = apiAnswer.data!.resendAt.difference(
        _readServerClock(apiAnswer.headers),
      );
      return resendDelay.isNegative ? Duration.zero : resendDelay;
    } on DioException catch (apiError) {
      throw apiError.response?.statusCode == 400
          ? const SignInFailure(SignInProblem.phoneRefused)
          : _convertError(apiError);
    }
  }

  Future<SignInResult> verifyCode(String phoneNumber, String codeDigits) async {
    try {
      final apiAnswer = await _identityApi.verifyOtp(
        otpVerification: OtpVerification(
          (verificationBuilder) => verificationBuilder
            ..phoneNumber = phoneNumber
            ..app = AppBrand.clientApp
            ..code = codeDigits,
        ),
      );
      return apiAnswer.data!;
    } on DioException catch (apiError) {
      throw _convertError(apiError);
    }
  }

  static const Duration _defaultRetryDelay = Duration(seconds: 60);

  final IdentityApi _identityApi;

  /// The clock of a phone can be wrong by minutes, so `resend_at` is compared
  /// with the clock of the server when the answer has it.
  DateTime _readServerClock(Headers answerHeaders) {
    final dateHeader = answerHeaders.value('date');
    if (dateHeader != null) {
      try {
        return parseHttpDate(dateHeader);
      } on FormatException {
        // Not a date: use the clock of the device.
      }
    }
    return readClock();
  }

  SignInFailure _convertError(DioException apiError) {
    final errorResponse = apiError.response;
    if (errorResponse?.statusCode == 429) {
      final retrySeconds = int.tryParse(
        errorResponse!.headers.value('retry-after') ?? '',
      );
      return SignInFailure(
        SignInProblem.tooManyRequests,
        retryDelay: retrySeconds == null
            ? _defaultRetryDelay
            : Duration(seconds: retrySeconds),
      );
    }
    final problemBody = errorResponse?.data;
    final problemCode = problemBody is Map ? problemBody['code'] : null;
    return SignInFailure(switch (problemCode) {
      'invalid_otp' => SignInProblem.wrongCode,
      'otp_expired' => SignInProblem.codeExpired,
      'otp_attempts_exceeded' => SignInProblem.tooManyWrongCodes,
      'account_disabled' => SignInProblem.accountDisabled,
      _ => SignInProblem.connectionLost,
    });
  }
}

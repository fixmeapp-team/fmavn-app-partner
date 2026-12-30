import 'package:dio/dio.dart';
import 'package:fmavn_api_client/fmavn_api_client.dart';

import '../app_language/language_controller.dart';

/// Creates the generated API client for [apiOrigin], such as
/// `https://api.example.com`.
///
/// It has no logging on purpose: requests carry phone numbers, codes and tokens.
FmavnApiClient createApiClient({
  required String apiOrigin,
  required LanguageController languageController,
  HttpClientAdapter? httpClientAdapter,
}) {
  final httpClient = Dio(
    BaseOptions(
      baseUrl: apiOrigin,
      connectTimeout: const Duration(seconds: 10),
      sendTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 20),
    ),
  );
  if (httpClientAdapter != null) {
    httpClient.httpClientAdapter = httpClientAdapter;
  }
  httpClient.interceptors.add(
    InterceptorsWrapper(
      onRequest: (requestOptions, requestHandler) {
        requestOptions.headers['Accept-Language'] =
            languageController.currentLanguage.languageCode;
        requestHandler.next(requestOptions);
      },
    ),
  );
  return FmavnApiClient(dio: httpClient);
}

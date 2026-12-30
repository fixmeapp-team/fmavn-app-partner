import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:fmavn_app_partner/api_access/client_factory.dart';
import 'package:fmavn_app_partner/app_language/language_controller.dart';
import 'package:fmavn_app_partner/app_language/language_option.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../test_support/fake_api.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('calls the health endpoint in the chosen language', () async {
    SharedPreferences.setMockInitialValues({});
    final languageController = LanguageController(
      sharedPreferences: await SharedPreferences.getInstance(),
      deviceLocales: const [Locale('en')],
    );
    final fakeApi = FakeApi()
      ..answerItems = [
        FakeApi.answerJson(200, {'status': 'ok'}),
      ];
    final apiClient = createApiClient(
      apiOrigin: 'https://api.example.com',
      languageController: languageController,
      httpClientAdapter: fakeApi,
    );

    final healthAnswer = await apiClient.getSystemApi().getHealthStatus();
    await languageController.chooseLanguage(LanguageOption.japanese);
    await apiClient.getSystemApi().getHealthStatus();

    expect(healthAnswer.statusCode, 200);
    expect(
      fakeApi.requestItems.first.uri,
      Uri.parse('https://api.example.com/v1/health'),
    );
    expect(
      [
        for (final requestItem in fakeApi.requestItems)
          requestItem.headers['Accept-Language'],
      ],
      ['en', 'ja'],
    );
  });
}

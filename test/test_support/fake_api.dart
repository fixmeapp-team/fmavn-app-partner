import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';

typedef AnswerBuilder = Future<ResponseBody> Function(RequestOptions request);

/// Answers the requests of the API client without a network, and records them.
class FakeApi implements HttpClientAdapter {
  final List<RequestOptions> requestItems = [];

  /// Answers in the order of the requests; the last one stays in use.
  List<AnswerBuilder> answerItems = [];

  static AnswerBuilder answerJson(
    int statusCode,
    Map<String, Object?> jsonBody, {
    Map<String, String> headerMap = const {},
  }) {
    return (_) async => ResponseBody.fromString(
      jsonEncode(jsonBody),
      statusCode,
      headers: {
        Headers.contentTypeHeader: [
          statusCode < 400 ? 'application/json' : 'application/problem+json',
        ],
        for (final headerEntry in headerMap.entries)
          headerEntry.key: [headerEntry.value],
      },
    );
  }

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) {
    requestItems.add(options);
    final answerBuilder = answerItems.length > 1
        ? answerItems.removeAt(0)
        : answerItems.first;
    return answerBuilder(options);
  }

  @override
  void close({bool force = false}) {}
}

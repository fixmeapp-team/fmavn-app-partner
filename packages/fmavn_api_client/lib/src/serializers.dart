//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_import

import 'package:one_of_serializer/any_of_serializer.dart';
import 'package:one_of_serializer/one_of_serializer.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/serializer.dart';
import 'package:built_value/standard_json_plugin.dart';
import 'package:built_value/iso_8601_date_time_serializer.dart';
import 'package:fmavn_api_client/src/date_serializer.dart';
import 'package:fmavn_api_client/src/model/date.dart';

import 'package:fmavn_api_client/src/model/account.dart';
import 'package:fmavn_api_client/src/model/account_gender.dart';
import 'package:fmavn_api_client/src/model/account_role.dart';
import 'package:fmavn_api_client/src/model/account_update.dart';
import 'package:fmavn_api_client/src/model/client_app.dart';
import 'package:fmavn_api_client/src/model/currency_code.dart';
import 'package:fmavn_api_client/src/model/field_error.dart';
import 'package:fmavn_api_client/src/model/health_status.dart';
import 'package:fmavn_api_client/src/model/language_item.dart';
import 'package:fmavn_api_client/src/model/language_list.dart';
import 'package:fmavn_api_client/src/model/list_page.dart';
import 'package:fmavn_api_client/src/model/otp_challenge.dart';
import 'package:fmavn_api_client/src/model/otp_request.dart';
import 'package:fmavn_api_client/src/model/otp_verification.dart';
import 'package:fmavn_api_client/src/model/problem_details.dart';
import 'package:fmavn_api_client/src/model/session_tokens.dart';
import 'package:fmavn_api_client/src/model/sign_in_result.dart';
import 'package:fmavn_api_client/src/model/token_refresh.dart';

part 'serializers.g.dart';

@SerializersFor([
  Account,
  AccountGender,
  AccountRole,
  AccountUpdate,
  ClientApp,
  CurrencyCode,
  FieldError,
  HealthStatus,
  LanguageItem,
  LanguageList,
  ListPage,$ListPage,
  OtpChallenge,
  OtpRequest,
  OtpVerification,
  ProblemDetails,
  SessionTokens,$SessionTokens,
  SignInResult,
  TokenRefresh,
])
Serializers serializers = (_$serializers.toBuilder()
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(LanguageItem)]),
        () => ListBuilder<LanguageItem>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltSet, [FullType(AccountRole)]),
        () => SetBuilder<AccountRole>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(FieldError)]),
        () => ListBuilder<FieldError>(),
      )
      ..add(ListPage.serializer)
      ..add(SessionTokens.serializer)
      ..add(const OneOfSerializer())
      ..add(const AnyOfSerializer())
      ..add(const DateSerializer())
      ..add(Iso8601DateTimeSerializer())
    ).build();

Serializers standardSerializers =
    (serializers.toBuilder()..addPlugin(StandardJsonPlugin())).build();

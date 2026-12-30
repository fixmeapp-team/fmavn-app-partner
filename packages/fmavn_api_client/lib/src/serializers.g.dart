// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'serializers.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializers _$serializers = (Serializers().toBuilder()
      ..add($ListPage.serializer)
      ..add($SessionTokens.serializer)
      ..add(Account.serializer)
      ..add(AccountGender.serializer)
      ..add(AccountRole.serializer)
      ..add(AccountUpdate.serializer)
      ..add(ClientApp.serializer)
      ..add(CurrencyCode.serializer)
      ..add(FieldError.serializer)
      ..add(HealthStatus.serializer)
      ..add(HealthStatusStatusEnum.serializer)
      ..add(LanguageItem.serializer)
      ..add(LanguageList.serializer)
      ..add(OtpChallenge.serializer)
      ..add(OtpRequest.serializer)
      ..add(OtpVerification.serializer)
      ..add(ProblemDetails.serializer)
      ..add(SignInResult.serializer)
      ..add(TokenRefresh.serializer)
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(FieldError)]),
          () => ListBuilder<FieldError>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(LanguageItem)]),
          () => ListBuilder<LanguageItem>())
      ..addBuilderFactory(
          const FullType(BuiltSet, const [const FullType(AccountRole)]),
          () => SetBuilder<AccountRole>()))
    .build();

// ignore_for_file: deprecated_member_use_from_same_package,type=lint

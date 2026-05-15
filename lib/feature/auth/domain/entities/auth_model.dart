import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_model.freezed.dart';

part 'auth_model.g.dart';

@freezed
abstract class Verify with _$Verify {
  const factory Verify({
    required String? phone,
    required String? accessToken,
    required String? refreshToken,
    @Default(0) int? userId,
  }) = _Verify;

  factory Verify.fromJson(Map<String, dynamic> json) => _$VerifyFromJson(json);
}

@freezed
abstract class TgResponse with _$TgResponse {
  const factory TgResponse({bool? ok, Result? result, bool? valid}) =
      _TgResponse;

  factory TgResponse.fromJson(Map<String, dynamic> json) =>
      _$TgResponseFromJson(json);
}

@freezed
abstract class Result with _$Result {
  const factory Result({
    @JsonKey(name: 'request_id') String? requestId,
    @JsonKey(name: 'phone_number') String? phoneNumber,
    @JsonKey(name: 'request_cost') double? requestCost,
    @JsonKey(name: 'remaining_balance') double? remainingBalance,
    @JsonKey(name: 'delivery_status') DeliveryStatus? deliveryStatus,
    @JsonKey(name: 'verification_status')
    VerificationStatus? verificationStatus,
  }) = _Result;

  factory Result.fromJson(Map<String, dynamic> json) => _$ResultFromJson(json);
}

@freezed
abstract class DeliveryStatus with _$DeliveryStatus {
  factory DeliveryStatus({
    String? status,
    @JsonKey(name: 'updated_at') int? updatedAt,
  }) = _DeliveryStatus;

  factory DeliveryStatus.fromJson(Map<String, dynamic> json) =>
      _$DeliveryStatusFromJson(json);
}

@freezed
abstract class VerificationStatus with _$VerificationStatus {
  factory VerificationStatus({
    String? status,
    int? updatedAt,
    int? codeEntered,
  }) = _VerificationStatus;

  factory VerificationStatus.fromJson(Map<String, dynamic> json) =>
      _$VerificationStatusFromJson(json);
}

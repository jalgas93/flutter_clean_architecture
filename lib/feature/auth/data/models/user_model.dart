import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_model.freezed.dart';

part 'user_model.g.dart';

@freezed
abstract class UserModel with _$UserModel {
  factory UserModel({
    @JsonKey(name: 'userId') int? userId,
    @JsonKey(name: 'phone') String? phone,
    @JsonKey(name: 'firstname') String? firstname,
    @JsonKey(name: 'lastname') String? lastname,
    @JsonKey(name: 'role') String? role,
    @JsonKey(name: 'device') DeviceModel? device,
    @JsonKey(name: 'location') LocationModel? location,
    @JsonKey(name: 'car') CarModel? car,
    @JsonKey(name: 'account') AccountModel? account,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);
}

@freezed
abstract class AccountModel with _$AccountModel {
  factory AccountModel({
    @JsonKey(name: 'accountId') int? accountId,
    @JsonKey(name: 'balance') num? balance,
    @JsonKey(name: 'ccy') String? ccy,
  }) = _AccountModel;

  factory AccountModel.fromJson(Map<String, dynamic> json) =>
      _$AccountModelFromJson(json);
}

@freezed
abstract class DeviceModel with _$DeviceModel {
  factory DeviceModel({
    @JsonKey(name: 'language') String? language,
    @JsonKey(name: 'fcmToken') String? fcmToken,
    @JsonKey(name: 'deviceName') String? deviceName,
    @JsonKey(name: 'deviceUuid') String? deviceUuid,
    @JsonKey(name: 'appBuildVersion') String? appBuildVersion,
  }) = _DeviceModel;

  factory DeviceModel.fromJson(Map<String, dynamic> json) =>
      _$DeviceModelFromJson(json);
}

@freezed
abstract class LocationModel with _$LocationModel {
  factory LocationModel({
    @JsonKey(name: 'latitude') double? latitude,
    @JsonKey(name: 'longitude') double? longitude,
    @JsonKey(name: 'country') String? country,
    @JsonKey(name: 'region') String? region,
    @JsonKey(name: 'city') String? city,
    @JsonKey(name: 'address') String? address,
  }) = _LocationModel;

  factory LocationModel.fromJson(Map<String, dynamic> json) =>
      _$LocationModelFromJson(json);
}

@freezed
abstract class CarModel with _$CarModel {
  factory CarModel({
    @JsonKey(name: 'carNumber') String? carNumber,
    @Default([]) List<ConnectorItemModel> connectors,
  }) = _CarModel;

  factory CarModel.fromJson(Map<String, dynamic> json) =>
      _$CarModelFromJson(json);
}

@freezed
abstract class ConnectorItemModel with _$ConnectorItemModel {
  const factory ConnectorItemModel({
    required int id,
    String? name,
    String? type,
  }) = _ConnectorItemModel;

  factory ConnectorItemModel.fromJson(Map<String, dynamic> json) =>
      _$ConnectorItemModelFromJson(json);
}

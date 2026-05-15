import 'package:freezed_annotation/freezed_annotation.dart';

part 'user.freezed.dart';

@freezed
abstract class User with _$User {
  const factory User({
    int? userId,
    String? phone,
    String? firstname,
    String? lastname,
    String? role,
    Device? device,
    Location? location,
    Car? car,
    Account? account,
  }) = _User;
}

@freezed
abstract class Account with _$Account {
  const factory Account({
    int? accountId,
    num? balance,
    String? ccy,
  }) = _Account;
}

@freezed
abstract class Device with _$Device {
  const factory Device({
    String? language,
    String? fcmToken,
    String? deviceName,
    String? deviceUuid,
    String? appBuildVersion,
  }) = _Device;
}

@freezed
abstract class Location with _$Location {
  const factory Location({
    double? latitude,
    double? longitude,
    String? country,
    String? region,
    String? city,
    String? address,
  }) = _Location;
}

@freezed
abstract class Car with _$Car {
  const factory Car({
    String? carNumber,
    @Default([]) List<ConnectorItem> connectors,
  }) = _Car;
}

@freezed
abstract class ConnectorItem with _$ConnectorItem {
  const factory ConnectorItem({
    required int id,
    String? name,
    String? type,
  }) = _ConnectorItem;
}
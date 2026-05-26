import 'package:flutter_clean_architecture/core/network/network_info.dart';
import 'package:injectable/injectable.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';

@LazySingleton(as: NetworkInfo)
class NetworkInfoImpl implements NetworkInfo {
  final InternetConnectionChecker checker;

  NetworkInfoImpl(this.checker);

  @override
  Future<bool> get isConnected async {
    return checker.hasConnection;
  }
}

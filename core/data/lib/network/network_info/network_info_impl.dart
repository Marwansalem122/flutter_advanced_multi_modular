import 'package:injectable/injectable.dart';
import 'package:data/network/network_info/network_info.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

@LazySingleton(as: NetworkInfo)
class NetworkInfoImpl extends NetworkInfo {
  @override
  Future<bool> get isConnected async {
    final result = await Connectivity().checkConnectivity();
    return result == ConnectivityResult.wifi ||
           result == ConnectivityResult.mobile ||
           result == ConnectivityResult.ethernet ||
           result == ConnectivityResult.vpn;
  }
}

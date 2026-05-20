import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:example_project/common/services/connectivity/domain/models/connectivity_status.dart';
import 'package:example_project/common/services/connectivity/domain/repositories/connectivity_repository.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ConnectivityRepository)
class ConnectivityRepositoryImpl implements ConnectivityRepository {
  ConnectivityRepositoryImpl({required Connectivity connectivity})
    : _connectivity = connectivity;

  final Connectivity _connectivity;

  @override
  Future<ConnectivityStatus> getStatus() async {
    final List<ConnectivityResult> connectivityResults = await _connectivity
        .checkConnectivity();

    return _mapConnectivityStatus(connectivityResults);
  }

  ConnectivityStatus _mapConnectivityStatus(
    List<ConnectivityResult> connectivityResults,
  ) {
    final bool isOnline = connectivityResults.any(
      (connectivityResult) => connectivityResult != ConnectivityResult.none,
    );

    return isOnline ? ConnectivityStatus.online : ConnectivityStatus.offline;
  }
}

import 'package:example_project/common/services/connectivity/domain/models/connectivity_status.dart';

abstract interface class ConnectivityRepository {
  Future<ConnectivityStatus> getStatus();
}

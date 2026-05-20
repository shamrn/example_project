enum ConnectivityStatus {
  online,
  offline;

  bool get isOffline => this == ConnectivityStatus.offline;
}

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class DebounceHelper {
  DebounceHelper(Duration duration) : _duration = duration;

  final Duration _duration;
  Timer? _timer;

  void run(VoidCallback action) {
    _timer?.cancel();
    _timer = Timer(_duration, action);
  }

  void dispose() {
    _timer?.cancel();
  }
}

import 'dart:io';

import 'package:example_project/common/app.dart';
import 'package:example_project/common/bloc/bloc_logger_initializer.dart';
import 'package:example_project/common/di/injector_initializer.dart';
import 'package:example_project/common/dio/dio_configurator.dart';
import 'package:example_project/common/ui/system_chrome_initializer.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_displaymode/flutter_displaymode.dart';

Future<void> run() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (Platform.isAndroid) {
    await FlutterDisplayMode.setHighRefreshRate();
  }

  await initSystemChrome();

  await initDependencies();

  configureDio();

  initBlocLogger();

  return runApp(const App());
}

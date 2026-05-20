import 'package:example_project/features/common/extensions/localization_extension.dart';
import 'package:example_project/features/common/widgets/flash_bars/error_bottom_flash_bar.dart';
import 'package:example_project/features/common/widgets/flash_bars/info_bottom_flash_bar.dart';
import 'package:flash/flash.dart';
import 'package:flutter/material.dart';

class BottomFlashBars {
  const BottomFlashBars({required BuildContext context}) : _context = context;

  final BuildContext _context;

  void showInfo({
    String? title,
    String? description,
    Duration duration = const Duration(seconds: 8),
  }) {
    DefaultFlashController<void>(
      _context,
      builder: (_, controller) => InfoBottomFlashBar(
        flashController: controller,
        title: title ?? '',
        description: description ?? '',
        duration: duration,
      ),
    ).show();
  }

  void showError({
    String? title,
    String? description,
    Duration duration = const Duration(seconds: 8),
  }) {
    DefaultFlashController<void>(
      _context,
      builder: (_, controller) => ErrorBottomFlashBar(
        flashController: controller,
        title: title ?? '',
        description: description ?? '',
        duration: duration,
      ),
    ).show();
  }

  void showUnknownError() {
    DefaultFlashController<void>(
      _context,
      builder: (context, controller) => ErrorBottomFlashBar(
        flashController: controller,
        title: context.locale.unknownErrorTitle,
        description: context.locale.unknownErrorDescription,
      ),
    ).show();
  }

  void showServerError([String? message]) {
    DefaultFlashController<void>(
      _context,
      builder: (context, controller) => ErrorBottomFlashBar(
        flashController: controller,
        title: context.locale.serverErrorTitle,
        description: message ?? context.locale.serverErrorDescription,
      ),
    ).show();
  }

  void showNoInternetError() {
    DefaultFlashController<void>(
      _context,
      builder: (context, controller) => ErrorBottomFlashBar(
        flashController: controller,
        title: context.locale.noInternetErrorTitle,
        description: context.locale.noInternetErrorDescription,
      ),
    ).show();
  }
}

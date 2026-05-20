import 'package:example_project/common/ui/app_colors.dart';
import 'package:example_project/features/common/widgets/flash_bars/base_bottom_flash_bar.dart';
import 'package:flash/flash.dart';
import 'package:flutter/material.dart';

class ErrorBottomFlashBar extends StatelessWidget {
  const ErrorBottomFlashBar({
    required FlashController<void> flashController,
    required String title,
    required String description,
    Duration duration = const Duration(seconds: 8),
    Widget? child,
    super.key,
  }) : _flashController = flashController,
       _title = title,
       _description = description,
       _duration = duration,
       _child = child;

  final FlashController<void> _flashController;
  final String _title;
  final String _description;
  final Duration _duration;
  final Widget? _child;

  @override
  Widget build(BuildContext context) {
    return BaseBottomFlashBar(
      flashController: _flashController,
      borderColor: AppColors.red,
      icon: const Icon(Icons.error),
      title: _title,
      description: _description,
      duration: _duration,
      child: _child,
    );
  }
}

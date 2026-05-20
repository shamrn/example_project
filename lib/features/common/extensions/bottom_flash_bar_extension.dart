import 'package:example_project/features/common/widgets/flash_bars/bottom_flash_bars.dart';
import 'package:flutter/material.dart';

extension BottomFlashBarExtension on BuildContext {
  BottomFlashBars get bottomFlashBars => BottomFlashBars(context: this);
}

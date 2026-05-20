import 'package:auto_route/auto_route.dart';
import 'package:example_project/common/ui/app_colors.dart';
import 'package:example_project/features/common/widgets/buttons/app_close_button.dart';
import 'package:example_project/features/common/widgets/sheets/bottom_sheet_title.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wolt_modal_sheet/wolt_modal_sheet.dart';

extension BottomSheetExtension on BuildContext {
  Future<T?> showBottomSheet<T>({
    required Widget child,
    bool isClosable = true,
    String? title,
    double? height,
    Color? backgroundColor = AppColors.backgroundSecond,
  }) {
    return WoltModalSheet.show<T>(
      context: this,
      modalTypeBuilder: (_) => const WoltBottomSheetType(),
      pageListBuilder: (bottomSheetContext) => [
        SliverWoltModalSheetPage(
          navBarHeight: 85.h,
          backgroundColor: backgroundColor,
          surfaceTintColor: backgroundColor,
          trailingNavBarWidget: Padding(
            padding: EdgeInsets.only(top: 12.h, left: 16.w, right: 16.w),
            child: Stack(
              children: [
                if (title != null) BottomSheetTitle(title: title),
                if (isClosable)
                  Positioned.fill(
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: AppCloseButton(onTap: router.maybePop),
                    ),
                  ),
              ],
            ),
          ),
          mainContentSliversBuilder: (bottomSheetContext) => [
            SliverSafeArea(
              bottom: false,
              sliver: SliverToBoxAdapter(
                child: SizedBox(height: height, child: child),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

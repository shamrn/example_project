import 'package:example_project/common/ui/app_colors.dart';
import 'package:example_project/common/ui/app_text_styles.dart';
import 'package:flash/flash.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BaseBottomFlashBar extends StatefulWidget {
  const BaseBottomFlashBar({
    required FlashController<void> flashController,
    required Color borderColor,
    required Widget icon,
    required String title,
    required String description,
    Duration duration = const Duration(seconds: 8),
    Widget? child,
    super.key,
  }) : _flashController = flashController,
       _borderColor = borderColor,
       _icon = icon,
       _title = title,
       _description = description,
       _duration = duration,
       _child = child;

  final FlashController<void> _flashController;
  final Color _borderColor;
  final Widget _icon;
  final String _title;
  final String _description;
  final Duration _duration;
  final Widget? _child;

  @override
  State<BaseBottomFlashBar> createState() => _BaseBottomFlashBarState();
}

class _BaseBottomFlashBarState extends State<BaseBottomFlashBar> {
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    Future.delayed(
      widget._duration,
      () => {if (mounted) widget._flashController.dismiss()},
    );
  }

  @override
  Widget build(BuildContext context) {
    return FlashBar(
      controller: widget._flashController,
      elevation: 8,
      behavior: FlashBehavior.floating,
      backgroundColor: AppColors.backgroundSecond,
      surfaceTintColor: AppColors.backgroundSecond,
      shadowColor: AppColors.shadowGrey.withValues(alpha: 0.2),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20.r),
        side: BorderSide(color: widget._borderColor, width: 1.w),
      ),
      padding: EdgeInsets.symmetric(horizontal: 13.w, vertical: 12.h),
      margin: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
      clipBehavior: Clip.antiAlias,
      shouldIconPulse: false,
      content: Column(
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              widget._icon,
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget._title,
                      style: AppTextStyles.notoSansDspBold.copyWith(
                        fontSize: 16.sp,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      widget._description,
                      style: AppTextStyles.notoSansDspRegular.copyWith(
                        fontSize: 14.sp,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (widget._child != null) ...[
            SizedBox(height: 16.h),
            widget._child!,
          ],
        ],
      ),
    );
  }
}

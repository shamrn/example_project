import 'package:example_project/common/ui/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BottomSheetTitle extends StatelessWidget {
  const BottomSheetTitle({required String title, super.key}) : _title = title;

  final String _title;

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      right: 48.w,
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          _title,
          style: AppTextStyles.notoSansDspBold.copyWith(fontSize: 20.sp),
        ),
      ),
    );
  }
}

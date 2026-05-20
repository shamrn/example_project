import 'package:example_project/common/ui/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppTextStyles {
  static final _text = TextStyle(
    fontStyle: FontStyle.normal,
    fontSize: 16.sp,
    color: AppColors.textFirst,
  );

  static final _notoSansDspText = _text.copyWith(
    fontFamily: 'noto_sand_display',
  );

  static TextStyle notoSansDspRegular = _notoSansDspText.copyWith(
    fontWeight: FontWeight.w400,
  );

  static TextStyle notoSansDspMedium = _notoSansDspText.copyWith(
    fontWeight: FontWeight.w500,
  );

  static TextStyle notoSansDspSemiBold = _notoSansDspText.copyWith(
    fontWeight: FontWeight.w600,
  );

  static TextStyle notoSansDspBold = _notoSansDspText.copyWith(
    fontWeight: FontWeight.w700,
  );
}

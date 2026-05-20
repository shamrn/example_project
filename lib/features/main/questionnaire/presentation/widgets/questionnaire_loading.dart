import 'package:example_project/common/ui/app_colors.dart';
import 'package:example_project/common/ui/app_sizes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class QuestionnaireLoading extends StatelessWidget {
  const QuestionnaireLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: AppSizes.baseHorizontalPadding,
        ),
        child: Column(
          children: [
            SizedBox(height: 12.h),
            const _HeaderLoading(),
            SizedBox(height: 22.h),
            const _LoadingBox(width: double.infinity, height: 72),
            SizedBox(height: 22.h),
            const _LoadingBox(width: double.infinity, height: 156),
            SizedBox(height: 16.h),
            const _LoadingBox(width: double.infinity, height: 58),
            SizedBox(height: 10.h),
            const _LoadingBox(width: double.infinity, height: 58),
            SizedBox(height: 10.h),
            const _LoadingBox(width: double.infinity, height: 58),
          ],
        ),
      ),
    );
  }
}

class _HeaderLoading extends StatelessWidget {
  const _HeaderLoading();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const _LoadingBox(width: 46, height: 46, isCircle: true),
        SizedBox(width: 12.w),
        const Expanded(child: _LoadingBox(width: double.infinity, height: 32)),
      ],
    );
  }
}

class _LoadingBox extends StatelessWidget {
  const _LoadingBox({
    required double width,
    required double height,
    bool isCircle = false,
  }) : _width = width,
       _height = height,
       _isCircle = isCircle;

  final double _width;
  final double _height;
  final bool _isCircle;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: _width == double.infinity ? double.infinity : _width.w,
      height: _height.h,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.shimmerBase,
          shape: _isCircle ? BoxShape.circle : BoxShape.rectangle,
          borderRadius: _isCircle ? null : BorderRadius.circular(22.r),
        ),
      ),
    );
  }
}

import 'package:example_project/common/ui/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

class ContainerShimmer extends StatelessWidget {
  const ContainerShimmer({
    required double width,
    required double height,
    BorderRadius? borderRadius,
    super.key,
  }) : _width = width,
       _height = height,
       _borderRadius = borderRadius;

  final double _width;
  final double _height;
  final BorderRadius? _borderRadius;

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.shimmerBase,
      highlightColor: AppColors.shimmerHighlight,
      child: SizedBox(
        width: _width,
        height: _height,
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: _borderRadius ?? .circular(20.r),
            color: AppColors.backgroundFirst,
          ),
        ),
      ),
    );
  }
}

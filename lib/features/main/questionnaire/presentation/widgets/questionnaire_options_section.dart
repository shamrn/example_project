import 'package:example_project/common/ui/app_colors.dart';
import 'package:example_project/common/ui/app_text_styles.dart';
import 'package:example_project/features/common/widgets/animations/scalable_tap.dart';
import 'package:example_project/features/main/questionnaire/presentation/models/questionnaire_option_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class QuestionnaireOptionsSection extends StatelessWidget {
  const QuestionnaireOptionsSection({
    required List<QuestionnaireOptionUi> options,
    required List<int> selectedOptionIds,
    required bool isMultiple,
    required ValueChanged<int> onOptionTap,
    super.key,
  }) : _options = options,
       _selectedOptionIds = selectedOptionIds,
       _isMultiple = isMultiple,
       _onOptionTap = onOptionTap;

  final List<QuestionnaireOptionUi> _options;
  final List<int> _selectedOptionIds;
  final bool _isMultiple;
  final ValueChanged<int> _onOptionTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: _options
          .map(
            (option) => Padding(
              padding: EdgeInsets.only(bottom: 10.h),
              child: _QuestionnaireOptionCard(
                option: option,
                isSelected: _selectedOptionIds.contains(option.id),
                isMultiple: _isMultiple,
                onTap: () => _onOptionTap(option.id),
              ),
            ),
          )
          .toList(),
    );
  }
}

class _QuestionnaireOptionCard extends StatelessWidget {
  const _QuestionnaireOptionCard({
    required QuestionnaireOptionUi option,
    required bool isSelected,
    required bool isMultiple,
    required VoidCallback onTap,
  }) : _option = option,
       _isSelected = isSelected,
       _isMultiple = isMultiple,
       _onTap = onTap;

  final QuestionnaireOptionUi _option;
  final bool _isSelected;
  final bool _isMultiple;
  final VoidCallback _onTap;

  @override
  Widget build(BuildContext context) {
    return ScalableTap(
      onTap: _onTap,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: _isSelected ? AppColors.accent : AppColors.backgroundSecond,
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(
            color: _isSelected ? AppColors.accent : AppColors.grey,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  _option.label,
                  style: AppTextStyles.notoSansDspMedium.copyWith(
                    fontSize: 16.sp,
                    color: _isSelected ? AppColors.white : AppColors.textFirst,
                  ),
                ),
              ),
              SizedBox(width: 12.w),
              _OptionIndicator(
                isSelected: _isSelected,
                isMultiple: _isMultiple,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OptionIndicator extends StatelessWidget {
  const _OptionIndicator({required bool isSelected, required bool isMultiple})
    : _isSelected = isSelected,
      _isMultiple = isMultiple;

  final bool _isSelected;
  final bool _isMultiple;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 24.w,
      height: 24.w,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: _isSelected ? AppColors.white : AppColors.transparent,
          shape: _isMultiple ? BoxShape.rectangle : BoxShape.circle,
          borderRadius: _isMultiple ? BorderRadius.circular(7.r) : null,
          border: Border.all(
            color: _isSelected ? AppColors.white : AppColors.grey,
            width: 2.w,
          ),
        ),
        child: _isSelected
            ? Icon(Icons.check_rounded, size: 18.r, color: AppColors.accent)
            : null,
      ),
    );
  }
}

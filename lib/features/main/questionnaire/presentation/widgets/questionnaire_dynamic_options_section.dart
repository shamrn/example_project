import 'package:example_project/common/ui/app_colors.dart';
import 'package:example_project/common/ui/app_text_styles.dart';
import 'package:example_project/features/common/extensions/localization_extension.dart';
import 'package:example_project/features/common/widgets/animations/scalable_tap.dart';
import 'package:example_project/features/main/questionnaire/presentation/models/questionnaire_dynamic_option_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class QuestionnaireDynamicOptionsSection extends StatelessWidget {
  const QuestionnaireDynamicOptionsSection({
    required List<QuestionnaireDynamicOptionUi> options,
    required QuestionnaireDynamicOptionUi? selectedOption,
    required bool isLoading,
    required ValueChanged<String> onQueryChanged,
    required ValueChanged<QuestionnaireDynamicOptionUi> onOptionTap,
    super.key,
  }) : _options = options,
       _selectedOption = selectedOption,
       _isLoading = isLoading,
       _onQueryChanged = onQueryChanged,
       _onOptionTap = onOptionTap;

  final List<QuestionnaireDynamicOptionUi> _options;
  final QuestionnaireDynamicOptionUi? _selectedOption;
  final bool _isLoading;
  final ValueChanged<String> _onQueryChanged;
  final ValueChanged<QuestionnaireDynamicOptionUi> _onOptionTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          onChanged: _onQueryChanged,
          style: AppTextStyles.notoSansDspMedium.copyWith(fontSize: 16.sp),
          decoration: InputDecoration(
            hintText: context.locale.questionnaireDynamicOptionsHint,
            hintStyle: AppTextStyles.notoSansDspRegular.copyWith(
              color: AppColors.textSecond,
            ),
            filled: true,
            fillColor: AppColors.backgroundSecond,
            prefixIcon: const Icon(Icons.search_rounded),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20.r),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        SizedBox(height: 12.h),
        if (_isLoading)
          Padding(
            padding: EdgeInsets.only(top: 20.h),
            child: const Center(child: CircularProgressIndicator()),
          )
        else if (_options.isEmpty)
          Padding(
            padding: EdgeInsets.only(top: 20.h),
            child: Text(
              context.locale.questionnaireDynamicOptionsEmpty,
              style: AppTextStyles.notoSansDspRegular.copyWith(
                fontSize: 15.sp,
                color: AppColors.textSecond,
              ),
            ),
          )
        else
          Column(
            children: _options
                .map(
                  (option) => Padding(
                    padding: EdgeInsets.only(bottom: 10.h),
                    child: _DynamicOptionCard(
                      option: option,
                      isSelected: _selectedOption?.code == option.code,
                      onTap: () => _onOptionTap(option),
                    ),
                  ),
                )
                .toList(),
          ),
      ],
    );
  }
}

class _DynamicOptionCard extends StatelessWidget {
  const _DynamicOptionCard({
    required QuestionnaireDynamicOptionUi option,
    required bool isSelected,
    required VoidCallback onTap,
  }) : _option = option,
       _isSelected = isSelected,
       _onTap = onTap;

  final QuestionnaireDynamicOptionUi _option;
  final bool _isSelected;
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
              if (_isSelected)
                Icon(Icons.check_rounded, color: AppColors.white, size: 22.r),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../theme/app_theme.dart';
import 'quiz_controller.dart';

class QuizPage extends GetView<QuizController> {
  const QuizPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
        title: const Text('数学练习'),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 16.w),
            child: Center(
              child: Obx(
                () => Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                  decoration: BoxDecoration(
                    color: AppColors.primaryOrange.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                  child: Text(
                    '${controller.currentQuestionIndex.value + 1}/${controller.totalQuestions}',
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primaryOrange,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Padding(
                  padding: EdgeInsets.all(16.w),
                  child: Column(
                    children: [
                      _buildQuestionCard(),
                      SizedBox(height: 20.h),
                      _buildHintCard(),
                      SizedBox(height: 24.h),
                      _buildActionButtons(),
                    ],
                  ),
                ),
              ),
            ),
            _buildBottomBar(),
          ],
        ),
      ),
    );
  }

  Widget _buildQuestionCard() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
            decoration: BoxDecoration(
              color: const Color(0xFFE6F0FF),
              borderRadius: BorderRadius.circular(6.r),
            ),
            child: Text(
              '四则运算',
              style: TextStyle(
                fontSize: 12.sp,
                color: AppColors.secondaryBlue,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          SizedBox(height: 24.h),
          Text(
            '32 × 25 - 56 = ?',
            style: TextStyle(
              fontSize: 28.sp,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          SizedBox(height: 32.h),
          _buildOption(0, 'A', '744'),
          SizedBox(height: 16.h),
          _buildOption(1, 'B', '756'),
          SizedBox(height: 16.h),
          _buildOption(2, 'C', '800'),
          SizedBox(height: 16.h),
          _buildOption(3, 'D', '844'),
        ],
      ),
    );
  }

  Widget _buildOption(int index, String letter, String text) {
    return Obx(() {
      final isSelected = controller.selectedAnswerIndex.value == index;
      final isSubmitted = controller.isSubmitted.value;
      final isCorrectAnswer = index == 1;
      final wasWrongSelection =
          isSelected && !isCorrectAnswer && isSubmitted;

      Color borderColor = const Color(0xFFE5E7EB);
      Color bgColor = Colors.transparent;
      Color letterBgColor = Colors.white;
      Color letterTextColor = AppColors.textSecondary;
      Color textColor = AppColors.textPrimary;

      if (isSelected && !isSubmitted) {
        borderColor = AppColors.primaryOrange;
        bgColor = AppColors.primaryOrange.withOpacity(0.05);
        letterBgColor = AppColors.primaryOrange;
        letterTextColor = Colors.white;
      }

      if (isSubmitted) {
        if (isCorrectAnswer) {
          borderColor = AppColors.successGreen;
          bgColor = AppColors.successGreen.withOpacity(0.05);
          letterBgColor = AppColors.successGreen;
          letterTextColor = Colors.white;
        } else if (wasWrongSelection) {
          borderColor = AppColors.errorRed;
          bgColor = AppColors.errorRed.withOpacity(0.05);
          letterBgColor = AppColors.errorRed;
          letterTextColor = Colors.white;
          textColor = AppColors.errorRed;
        }
      }

      return GestureDetector(
        onTap: isSubmitted ? null : () => controller.selectAnswer(index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: borderColor, width: 2),
          ),
          child: Row(
            children: [
              Container(
                width: 36.w,
                height: 36.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: letterBgColor,
                  border: Border.all(
                    color: isSelected || (isSubmitted && isCorrectAnswer)
                        ? Colors.transparent
                        : const Color(0xFFD1D5DB),
                    width: 1.5,
                  ),
                ),
                child: Center(
                  child: Text(
                    letter,
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                      color: letterTextColor,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 16.w),
              Expanded(
                child: Text(
                  text,
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w500,
                    color: textColor,
                  ),
                ),
              ),
              if (isSubmitted && isCorrectAnswer)
                Icon(
                  Icons.check_circle,
                  color: AppColors.successGreen,
                  size: 24.r,
                ),
              if (wasWrongSelection)
                Icon(
                  Icons.cancel,
                  color: AppColors.errorRed,
                  size: 24.r,
                ),
            ],
          ),
        ),
      );
    });
  }

  Widget _buildHintCard() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: AppColors.yellowCardBg,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        children: [
          Icon(
            Icons.lightbulb_outline,
            color: AppColors.primaryOrange,
            size: 22.r,
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: Text(
              '小提示：可以先把32拆分成4×8哦~',
              style: TextStyle(
                fontSize: 14.sp,
                color: const Color(0xFF8C6B14),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildActionButton(Icons.edit_outlined, '草稿纸'),
        _buildActionButton(Icons.star_border, '收藏'),
        _buildActionButton(Icons.error_outline, '报错'),
      ],
    );
  }

  Widget _buildActionButton(IconData icon, String label) {
    return Column(
      children: [
        Container(
          width: 52.w,
          height: 52.w,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Icon(
            icon,
            color: AppColors.textSecondary,
            size: 26.r,
          ),
        ),
        SizedBox(height: 8.h),
        Text(
          label,
          style: TextStyle(
            fontSize: 12.sp,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildBottomBar() {
    return Container(
      padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 32.h),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Obx(() {
        final hasSelection = controller.selectedAnswerIndex.value != -1;
        final isSubmitted = controller.isSubmitted.value;
        final isCorrect = controller.isCorrect.value;

        String buttonText;
        Color buttonColor;
        VoidCallback? onPressed;

        if (!hasSelection) {
          buttonText = '请选择答案';
          buttonColor = const Color(0xFFD1D5DB);
          onPressed = null;
        } else if (isSubmitted) {
          if (isCorrect) {
            buttonText = '回答正确';
            buttonColor = AppColors.successGreen;
            onPressed = null;
          } else {
            buttonText = '下一题';
            buttonColor = AppColors.primaryOrange;
            onPressed = controller.nextQuestion;
          }
        } else {
          buttonText = '提交答案';
          buttonColor = AppColors.primaryOrange;
          onPressed = controller.submitAnswer;
        }

        return SizedBox(
          width: double.infinity,
          height: 56.h,
          child: ElevatedButton(
            onPressed: onPressed,
            style: ElevatedButton.styleFrom(
              backgroundColor: buttonColor,
              disabledBackgroundColor: buttonColor.withOpacity(0.5),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16.r),
              ),
              elevation: hasSelection ? 2 : 0,
            ),
            child: Text(
              buttonText,
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        );
      }),
    );
  }
}

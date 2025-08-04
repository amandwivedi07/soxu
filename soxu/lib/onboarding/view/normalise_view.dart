import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:soxu/home/view/home_view.dart';
import 'package:soxu/utils/app_colors.dart';
import 'package:soxu/utils/app_images.dart';

import 'package:soxu/utils/custom_button.dart';
import 'package:soxu/utils/dimensions.dart';

class NormaliseView extends StatelessWidget {
  const NormaliseView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: Dimensions.pagePadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(
                height: 40,
              ),
              Center(
                child: Image.asset(
                  AppImages.normaliseImage,
                  width: 240,
                  height: 200,
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              const Text(
                'It’s time to normlise',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Text(
                'sexual wellness',
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primaryColor,
                ),
              ),
              const SizedBox(
                height: 12,
              ),
              Text(
                "Welcome! Soxu is a safe, inclusive space for exploring sexual wellness and intimacy. Please respect everyone, honouring all genders and orientations, and always prioritize consent, respecting boundaries. ",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: Colors.black.withOpacity(0.5),
                ),
              ),
              const SizedBox(
                height: 12,
              ),
              Text(
                "Maintain privacy by keeping discussions confidential and offer supportive, constructive advice. Share accurate, helpful information while keeping content respectful and avoiding explicit material.",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: Colors.black.withOpacity(0.5),
                ),
              ),
              const SizedBox(
                height: 12,
              ),
              Text(
                "If you witness misconduct, report it to moderators. Thank you for fostering a respectful community!",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: Colors.black.withOpacity(0.5),
                ),
              ),
              const Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: CustomButton(
                      title: 'I Understand',
                      onTap: () {
                        Get.to(() => const HomeView());
                      },
                      backgroundColor: AppColors.primaryColor,
                      textColor: Colors.white,
                      fontSize: 18,
                      borderRadius: 12,
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:soxu/utils/app_colors.dart';
import 'package:soxu/utils/app_images.dart';
import 'package:soxu/utils/app_styles.dart';
import 'package:soxu/utils/dimensions.dart';

class AboutUsView extends StatelessWidget {
  const AboutUsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: Dimensions.pagePadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              Center(child: Image.asset(AppImages.aboutUs)),
              const SizedBox(height: 12),
              Text(
                'about Us',
                style: AppTextStyles.custom(
                  color: AppColors.blackColor,
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                "so into you",
                style: AppTextStyles.custom(
                  color: AppColors.primaryColor,
                  fontSize: 46,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(
                height: 12,
              ),
              Text(
                "Welcome! Soxu is a safe, inclusive space for exploring sexual wellness and intimacy. Soxu, short for So Into You, is an India-based sexual wellness & intimacy brand that is passionate about enhancing intimacy and pleasure beyond the bedroom. Our mission is to provide sensual experiences that ignite all senses, allowing individuals to indulge in their deepest fantasies.",
                style: AppTextStyles.custom(
                  color: const Color(0xff140F2D),
                  fontSize: 16,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

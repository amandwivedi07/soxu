import 'package:flutter/material.dart';
import 'package:soxu/utils/app_colors.dart';
import 'package:soxu/utils/dimensions.dart';

class OnboardingHeaderSection extends StatelessWidget {
  final String heading;
  final String subHeading;

  const OnboardingHeaderSection({
    super.key,
    required this.heading,
    required this.subHeading,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: Dimensions.verticalPadding),
        GestureDetector(
          onTap: () {
            Navigator.pop(context);
          },
          child: const Icon(
            Icons.arrow_back,
            color: AppColors.blackColor,
          ),
        ),
        const SizedBox(height: Dimensions.verticalPadding),
        Text(
          heading,
          style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                color: AppColors.blackColor,
                letterSpacing: 0.25,
              ),
        ),
        const SizedBox(height: 8),
        Text(
          subHeading,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontSize: 14,
                color: AppColors.greyColor,
                letterSpacing: 0.25,
              ),
        ),
        const SizedBox(height: 64),
      ],
    );
  }
}

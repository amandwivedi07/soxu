import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:soxu/onboarding/view/phone_number_view.dart';
import 'package:soxu/utils/app_colors.dart';
import 'package:soxu/utils/app_images.dart';
import 'package:soxu/utils/app_styles.dart';
import 'package:soxu/utils/custom_button.dart';

class OnboardingFirstView extends StatelessWidget {
  const OnboardingFirstView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              AppImages.onboardingFirstImage,
              fit: BoxFit.cover,
            ),
            Positioned(
              left: 16,
              right: 16,
              bottom: 16,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CustomButton(
                    title: 'Use cell phone number',
                    onTap: () {
                      Get.to(() => const PhoneNumberView());
                    },
                    backgroundColor: AppColors.primaryColor,
                    textColor: Colors.white,
                    fontSize: 18,
                    borderRadius: 12,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 12),
                  ),
                  const SizedBox(height: 16),
                  const TermsAndConditionsFooter(
                    termsUrl: 'https://example.com/terms',
                    guidelinesUrl: 'https://example.com/guidelines',
                    privacyPolicyUrl: 'https://example.com/privacy',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TermsAndConditionsFooter extends StatelessWidget {
  final String termsUrl;
  final String guidelinesUrl;
  final String privacyPolicyUrl;

  const TermsAndConditionsFooter({
    super.key,
    required this.termsUrl,
    required this.guidelinesUrl,
    required this.privacyPolicyUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      child: RichText(
        textAlign: TextAlign.center,
        text: TextSpan(
          style: Theme.of(context).textTheme.bodySmall,
          children: [
            TextSpan(
              text: 'By signing up, you agree to our ',
              style: AppTextStyles.custom(fontSize: 12, color: Colors.white),
            ),
            _createHyperlink('Terms and Conditions', termsUrl),
            TextSpan(
              text: ', ',
              style: AppTextStyles.custom(fontSize: 12, color: Colors.white),
            ),
            _createHyperlink('Safety and Community Guidelines', guidelinesUrl),
            TextSpan(
              text: ' and ',
              style: AppTextStyles.custom(fontSize: 12, color: Colors.white),
            ),
            _createHyperlink('Privacy Policy', privacyPolicyUrl),
            const TextSpan(text: '.'),
          ],
        ),
      ),
    );
  }

  TextSpan _createHyperlink(String text, String url) {
    return TextSpan(
      text: text,
      style: const TextStyle(
        color: Colors.white,
        decoration: TextDecoration.underline,
        decorationColor: Colors.white,
      ),
      recognizer: TapGestureRecognizer()
        ..onTap = () async {
          // if (await canLaunch(url)) {
          //   await launch(url);
          // }
        },
    );
  }
}

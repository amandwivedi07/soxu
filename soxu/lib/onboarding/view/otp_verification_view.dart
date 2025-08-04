import 'package:flutter/material.dart';

import 'package:get/route_manager.dart';
import 'package:pinput/pinput.dart';
import 'package:soxu/onboarding/view/date_of_birth_view.dart';
import 'package:soxu/onboarding/widget/onboarding_header.dart';
import 'package:soxu/utils/app_colors.dart';
import 'package:soxu/utils/custom_button.dart';
import 'package:soxu/utils/dimensions.dart';

class OtpVerificationView extends StatefulWidget {
  const OtpVerificationView({super.key});

  @override
  State<OtpVerificationView> createState() => _OtpVerificationViewState();
}

class _OtpVerificationViewState extends State<OtpVerificationView> {
  final TextEditingController _otpController = TextEditingController();
  bool _isButtonEnabled = false;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        floatingActionButton: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24),
              child: CustomFloatingActionButton(
                onPressed: _isButtonEnabled ? _onButtonPressed : null,
                isDisabled: !_isButtonEnabled,
              ),
            ),
          ],
        ),
        body: Padding(
          padding: Dimensions.pagePadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const OnboardingHeaderSection(
                heading: 'Verify your phone number',
                subHeading: "We've sent a 6-digit code to your phone number",
              ),
              Pinput(
                length: 6,
                controller: _otpController,
                onCompleted: (pin) {
                  setState(() {
                    _isButtonEnabled = pin.length == 6;
                  });
                },
                onChanged: (value) {
                  setState(() {
                    _isButtonEnabled = value.length == 6;
                  });
                },
                defaultPinTheme: PinTheme(
                  width: 56,
                  height: 56,
                  textStyle: const TextStyle(
                    fontSize: 20,
                    color: AppColors.blackColor,
                    fontWeight: FontWeight.w600,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.lightGreyColor),
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                focusedPinTheme: PinTheme(
                  width: 56,
                  height: 56,
                  textStyle: const TextStyle(
                    fontSize: 20,
                    color: AppColors.blackColor,
                    fontWeight: FontWeight.w600,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.primaryColor),
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
              const SizedBox(height: 64),
            ],
          ),
        ),
      ),
    );
  }

  void _onButtonPressed() {
    Get.to(() => const DateOfBirthView());
  }
}

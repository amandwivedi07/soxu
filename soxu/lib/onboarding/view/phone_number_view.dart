import 'package:flutter/material.dart';
import 'package:country_code_picker/country_code_picker.dart';

import 'package:get/route_manager.dart';
import 'package:soxu/onboarding/view/otp_verification_view.dart';
import 'package:soxu/onboarding/widget/onboarding_header.dart';
import 'package:soxu/utils/app_colors.dart';
import 'package:soxu/utils/custom_button.dart';
import 'package:soxu/utils/dimensions.dart';

class PhoneNumberView extends StatefulWidget {
  const PhoneNumberView({super.key});

  @override
  State<PhoneNumberView> createState() => _PhoneNumberViewState();
}

class _PhoneNumberViewState extends State<PhoneNumberView> {
  final TextEditingController _phoneController = TextEditingController();
  bool _isButtonEnabled = false;

  @override
  void initState() {
    super.initState();
    // Automatically check the input and enable the button when the length is 10 or more
    _phoneController.addListener(() {
      setState(() {
        _isButtonEnabled = _phoneController.text.length >= 10;
      });
    });
  }

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  CountryCode selectedCountry = CountryCode.fromCountryCode('IN');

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
                heading: 'Enter your phone number',
                subHeading: 'We will send you a verification code',
              ),
              Row(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      border:
                          Border.all(color: AppColors.lightGreyColor, width: 2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: CountryCodePicker(
                      onChanged: (CountryCode countryCode) {
                        setState(() {
                          selectedCountry = countryCode;
                        });
                      },
                      initialSelection: 'IN',
                      showCountryOnly: false,
                      showOnlyCountryWhenClosed: false,
                      alignLeft: false,
                      padding: EdgeInsets.zero,
                      textStyle: const TextStyle(
                        fontSize: 16,
                        color: AppColors.blackColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Container(
                      height: 48,
                      decoration: BoxDecoration(
                        border: Border.all(
                            color: _isButtonEnabled
                                ? AppColors.primaryColor
                                : AppColors.lightGreyColor,
                            width: 2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: TextField(
                          controller: _phoneController, // Linked controller
                          decoration: const InputDecoration(
                            hintText: '7999999999',
                            border: InputBorder.none,
                            hintStyle: TextStyle(
                              color: AppColors.greyColor,
                              fontSize: 16,
                            ),
                          ),
                          keyboardType: TextInputType.phone,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 64),
            ],
          ),
        ),
      ),
    );
  }

  void _onButtonPressed() {
    Get.to(() => const OtpVerificationView());
    // Action when button is pressed
    // print(
    //     "Phone number submitted: ${_selectedCountry.dialCode}${_phoneController.text}");
  }
}

import 'package:flutter/material.dart';

import 'package:get/route_manager.dart';
import 'package:soxu/onboarding/view/date_of_birth_view.dart';

import 'package:soxu/onboarding/widget/onboarding_header.dart';
import 'package:soxu/utils/app_colors.dart';
import 'package:soxu/utils/custom_button.dart';
import 'package:soxu/utils/dimensions.dart';

class PersonalDetailView extends StatefulWidget {
  const PersonalDetailView({super.key});

  @override
  State<PersonalDetailView> createState() => _PersonalDetailViewState();
}

class _PersonalDetailViewState extends State<PersonalDetailView> {
  bool _isButtonEnabled = false;

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _nameController.addListener(_updateButtonState);
    _emailController
        .addListener(_updateButtonState); // Add listener to email controller
  }

  void _updateButtonState() {
    setState(() {
      _isButtonEnabled =
          _nameController.text.isNotEmpty && _emailController.text.isNotEmpty;
    });
  }

  @override
  void dispose() {
    _nameController.removeListener(_updateButtonState);
    _emailController.removeListener(
        _updateButtonState); // Remove listener from email controller
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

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
                onPressed: 
                 _isButtonEnabled
                    ? () {
                        Get.to(() => const DateOfBirthView());
                      }
                    : null,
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
                heading: 'What shall we call you?',
                subHeading: "We won’t show it on your profile",
              ),
              Container(
                height: Dimensions.textFieldHeight,
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.lightGreyColor, width: 2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: TextField(
                    controller: _nameController, // Linked controller
                    decoration: const InputDecoration(
                      hintText: 'John Doe',
                      border: InputBorder.none,
                      hintStyle: TextStyle(
                        color: AppColors.greyColor,
                        fontSize: 16,
                      ),
                    ),
                    keyboardType: TextInputType.name,
                  ),
                ),
              ),
              const SizedBox(
                height: 32,
              ),
              Container(
                height: Dimensions.textFieldHeight,
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.lightGreyColor, width: 2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: TextField(
                    controller: _emailController, // Linked controller
                    decoration: const InputDecoration(
                      hintText: 'email@example.com',
                      border: InputBorder.none,
                      hintStyle: TextStyle(
                        color: AppColors.greyColor,
                        fontSize: 16,
                      ),
                    ),
                    keyboardType: TextInputType.emailAddress,
                  ),
                ),
              ),
              const SizedBox(
                height: 32,
              ),
              ElevatedButton(
                  onPressed: () {
                    Get.to(() => const DateOfBirthView());
                  },
                  child: const Text('Next')),
            ],
          ),
        ),
      ),
    );
  }
}

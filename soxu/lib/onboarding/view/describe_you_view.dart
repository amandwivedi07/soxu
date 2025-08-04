import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:soxu/onboarding/view/normalise_view.dart';
import 'package:soxu/onboarding/widget/onboarding_header.dart';
import 'package:soxu/utils/app_colors.dart';
import 'package:soxu/utils/custom_button.dart';
import 'package:soxu/utils/dimensions.dart';

class WhatDescribeYou extends StatefulWidget {
  const WhatDescribeYou({super.key});

  @override
  State<WhatDescribeYou> createState() => _WhatDescribeYouState();
}

class _WhatDescribeYouState extends State<WhatDescribeYou> {
  String? selectedGender;
  String? selectedGenderDetail;

  final List<Map<String, String>> genderOptions = [
    {'key': 'female', 'displayName': 'Woman'},
    {'key': 'male', 'displayName': 'Man'},
    {'key': 'nonBinary', 'displayName': 'Non-Binary'},
  ];

  final Map<String, List<String>> genderDetails = {
    'female': ['Intersex Woman', 'Cisgender Woman', 'Transgender Woman'],
    'male': ['Intersex Man', 'Cisgender Man', 'Transgender Man'],
    'nonBinary': ['Genderqueer', 'Genderfluid', 'Agender'],
  };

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
                onPressed: () {},
                isDisabled: false,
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
                heading: 'What describes you?',
                subHeading:
                    "Identify yourself however you'd like. It helps us customise your experience better.",
              ),
              const SizedBox(height: 32),
              ListView.builder(
                shrinkWrap: true,
                itemCount: genderOptions.length,
                itemBuilder: (context, index) {
                  final option = genderOptions[index];
                  final isSelected = selectedGender == option['key'];
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12.0),
                    child: InkWell(
                      onTap: () {
                        setState(() {
                          selectedGender = option['key'];
                        });
                      },
                      child: ListTile(
                        title: Text(option['displayName']!),
                        leading: Radio<String>(
                          value: option['key']!,
                          groupValue: selectedGender,
                          onChanged: (value) {
                            setState(() {
                              selectedGender = value;
                            });
                          },
                          fillColor: WidgetStateProperty.resolveWith<Color>(
                            (Set<WidgetState> states) {
                              if (states.contains(WidgetState.selected)) {
                                return AppColors.primaryColor;
                              }
                              return AppColors.greyColor;
                            },
                          ),
                        ),
                        shape: RoundedRectangleBorder(
                          side: BorderSide(
                            color: isSelected
                                ? AppColors.primaryColor
                                : AppColors.greyColor,
                            width: 1,
                          ),
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  );
                },
              ),
              selectedGender != null
                  ? GestureDetector(
                      onTap: () {
                        _showGenderDetailsBottomSheet();
                      },
                      child: const Row(
                        children: [
                          Text(
                            '+',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                              color: AppColors.primaryColor,
                            ),
                          ),
                          SizedBox(
                            width: 4,
                          ),
                          Text(
                            'Add more details about your gender',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: AppColors.primaryColor,
                            ),
                          )
                        ],
                      ),
                    )
                  : const SizedBox(),
            ],
          ),
        ),
      ),
    );
  }

  void _showGenderDetailsBottomSheet() {
    showModalBottomSheet(
      backgroundColor: Colors.white,
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setState) {
            final detailOptions = genderDetails[selectedGender] ?? [];
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: 16),
                Padding(
                  padding: Dimensions.pagePadding,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Add more details about your gender',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          Get.back();
                        },
                        icon: const Icon(
                          Icons.close,
                          size: 20,
                        ),
                      )
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                ListView.builder(
                  shrinkWrap: true,
                  itemCount: detailOptions.length,
                  itemBuilder: (context, index) {
                    final detail = detailOptions[index];
                    return Column(
                      children: [
                        InkWell(
                          onTap: () {
                            setState(() {
                              selectedGenderDetail = detail;
                            });
                          },
                          child: Padding(
                            padding: Dimensions.pagePadding,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  detail,
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.grey.shade700,
                                  ),
                                ),
                                Radio<String>(
                                  value: detail,
                                  groupValue: selectedGenderDetail,
                                  onChanged: (value) {
                                    setState(() {
                                      selectedGenderDetail = value;
                                    });
                                  },
                                  activeColor: AppColors.primaryColor,
                                ),
                              ],
                            ),
                          ),
                        ),
                        if (index < detailOptions.length - 1)
                          Divider(height: 1, color: Colors.grey.shade200),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 16),
                Padding(
                  padding: Dimensions.pagePadding,
                  child: Row(
                    children: [
                      Expanded(
                        child: CustomButton(
                          title: 'Save and Skip',
                          onTap: () {
                            Get.to(() => const NormaliseView());
                            // Get.to(() => const PhoneNumberView());
                          },
                          backgroundColor: AppColors.primaryColor,
                          textColor: Colors.white,
                          fontSize: 18,
                          borderRadius: 12,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 12),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
              ],
            );
          },
        );
      },
    );
  }
}

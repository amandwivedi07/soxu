import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:soxu/onboarding/view/personal_detail_view.dart';
import 'package:soxu/onboarding/widget/onboarding_header.dart';
import 'package:soxu/utils/app_colors.dart';
import 'package:soxu/utils/custom_button.dart';
import 'package:soxu/utils/dimensions.dart';

class DateOfBirthView extends StatefulWidget {
  const DateOfBirthView({super.key});

  @override
  State<DateOfBirthView> createState() => _DateOfBirthViewState();
}

class _DateOfBirthViewState extends State<DateOfBirthView> {
  bool _isButtonEnabled = false;
  DateTime? _selectedDate;

  final List<String> _monthNames = [
    "Jan",
    "Feb",
    "Mar",
    "Apr",
    "May",
    "Jun",
    "Jul",
    "Aug",
    "Sep",
    "Oct",
    "Nov",
    "Dec"
  ];

  void _showDatePicker() async {
    DateTime initialDate =
        DateTime.now().subtract(const Duration(days: 365 * 24));
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );

    if (pickedDate != null) {
      setState(() {
        _selectedDate = pickedDate;
        _isButtonEnabled = true;
      });
    }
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
                heading: 'What’s your date of birth?',
                subHeading:
                    "Your age will appear on your profile. Your date of birth will remain private.",
              ),
              const SizedBox(height: 16),
              GestureDetector(
                onTap: _showDatePicker,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.lightGreyColor),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Center(
                    child: Text(
                      _selectedDate != null
                          ? "${_monthNames[_selectedDate!.month - 1]} ${_selectedDate!.day} ${_selectedDate!.year}"
                          : "${_monthNames[DateTime.now().month - 1]} ${DateTime.now().day} ${DateTime.now().year - 24}",
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: AppColors.blackColor,
                      ),
                    ),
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
    if (_selectedDate != null) {
      int age = DateTime.now().year - _selectedDate!.year;
      if (DateTime.now().month < _selectedDate!.month ||
          (DateTime.now().month == _selectedDate!.month &&
              DateTime.now().day < _selectedDate!.day)) {
        age--;
      }

      showCupertinoDialog(
        context: context,
        builder: (BuildContext context) {
          return CupertinoAlertDialog(
            title: Text(
              "You're $age ?",
              style: Theme.of(context)
                  .textTheme
                  .headlineLarge!
                  .copyWith(fontSize: 16),
            ),
            content: Text(
              "Please make sure this is your correct age. As this cannot be changed later.",
              style: Theme.of(context)
                  .textTheme
                  .bodyLarge!
                  .copyWith(fontSize: 16, color: AppColors.greyColor),
            ),
            actions: [
              CupertinoDialogAction(
                child: const Text(
                  "Edit",
                  style: TextStyle(
                    fontSize: 16,
                    color: AppColors.blackColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                onPressed: () {
                  Get.back();
                  _showDatePicker();
                },
              ),
              CupertinoDialogAction(
                child: const Text(
                  "Confirm",
                  style: TextStyle(
                    fontSize: 16,
                    color: AppColors.primaryColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                onPressed: () {
                  Get.to(() => const PersonalDetailView());

                  // Add your confirmation logic here
                },
              ),
            ],
          );
        },
      );
    }
  }
}

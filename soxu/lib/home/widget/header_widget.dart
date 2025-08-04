import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:soxu/home/view/search_view.dart';
import 'package:soxu/utils/app_colors.dart';
import 'package:soxu/utils/app_images.dart';

class HeaderWidget extends StatelessWidget {
  final bool backButton;
  const HeaderWidget({super.key, this.backButton = false});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          if (backButton) ...[
            IconButton(
              onPressed: () {
                Get.back();
              },
              icon: const Icon(
                Icons.arrow_back,
                color: AppColors.blackColor,
              ),
            ),
          ] else ...[
            Image.asset(
              AppImages.splashImage,
              height: 22,
              width: 120,
              color: AppColors.primaryColor,
            ),
          ],
          Row(
            children: [
              IconButton(
                onPressed: () {
                  Get.to(() => const SearchView());
                },
                icon: const Icon(
                  Icons.search,
                  color: AppColors.blackColor,
                  size: 26,
                ),
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(
                  Icons.shopping_bag_outlined,
                  color: AppColors.blackColor,
                  size: 26,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

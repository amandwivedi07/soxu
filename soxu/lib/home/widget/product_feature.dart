import 'package:flutter/material.dart';
import 'package:soxu/utils/app_colors.dart';
import 'package:soxu/utils/app_styles.dart';
import 'package:soxu/utils/dimensions.dart';

class ProductFeatureWidget extends StatelessWidget {
  const ProductFeatureWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: Dimensions.pagePadding,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Product Features',
                style: AppTextStyles.custom(
                  color: AppColors.blackColor,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const Icon(
                Icons.minimize,
                color: Colors.black,
              )
            ],
          ),
          const SizedBox(
            height: 16,
          ),
          Text(
            "Soxu™ Cruise is a sonic clit vibrator ideal for those looking to experience bigger, longer, and more intense orgasms. Made from premium body-safe silicone and completely waterproof, SONA™ Cruise is created to give you multiple and intense orgasms.",
            style: AppTextStyles.custom(
              color: Colors.grey.shade600,
              fontSize: 12,
              fontWeight: FontWeight.w400,
            ),
          )
        ],
      ),
    );
  }
}

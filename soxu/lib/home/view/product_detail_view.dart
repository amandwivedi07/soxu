import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';
import 'package:soxu/home/widget/header_widget.dart';
import 'package:soxu/home/widget/price_card.dart';
import 'package:soxu/home/widget/product_feature.dart';
import 'package:soxu/utils/app_colors.dart';
import 'package:soxu/utils/app_images.dart';
import 'package:soxu/utils/app_styles.dart';
import 'package:soxu/utils/custom_button.dart';
import 'package:soxu/utils/dimensions.dart';

class ProductDetailView extends StatelessWidget {
  const ProductDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SafeArea(
            child: SingleChildScrollView(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
          Stack(
            children: [
              CarouselSlider.builder(
                itemCount: 2,
                options: CarouselOptions(
                  height: 550,
                  viewportFraction: 1.0,
                  enlargeCenterPage: false,
                  autoPlay: true,
                  onPageChanged: (index, reason) {
                    // You can add state management here if needed
                  },
                ),
                itemBuilder: (context, index, realIndex) {
                  final images = [AppImages.homeHeader, AppImages.productImage];
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.asset(
                      images[index],
                      width: double.infinity,
                      height: 550,
                      fit: BoxFit.cover,
                    ),
                  );
                },
              ),
              Positioned(
                bottom: 16,
                left: 0,
                right: 0,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [0, 1].map((index) {
                    return Container(
                      width: 8,
                      height: 8,
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withOpacity(index == 0 ? 0.9 : 0.4),
                      ),
                    );
                  }).toList(),
                ),
              ),
              const HeaderWidget(
                backButton: true,
              )
            ],
          ),
          Column(
            children: [
              Padding(
                padding: Dimensions.pagePadding,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(
                      height: 8,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            RatingBar.builder(
                              initialRating: 3,
                              minRating: 1,
                              direction: Axis.horizontal,
                              allowHalfRating: true,
                              itemCount: 5,
                              itemSize: 14,
                              itemPadding:
                                  const EdgeInsets.symmetric(horizontal: 2.0),
                              itemBuilder: (context, _) => const Icon(
                                Icons.star,
                                color: Colors.amber,
                              ),
                              onRatingUpdate: (rating) {},
                            ),
                            const SizedBox(
                              width: 4,
                            ),
                            const Text(
                              '4.5',
                              style: TextStyle(color: Colors.black),
                            ),
                          ],
                        ),
                        IconButton(
                          icon: const Icon(Icons.favorite_border),
                          onPressed: () {},
                        ),
                      ],
                    ),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Slay™ Cruise',
                          style: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                    const Text(
                      'Soxu™ Cruise uses gentle sonic waves instead of conventional vibrations for clitoral stimulation, and ensures no drop in intensity.',
                      style: TextStyle(fontSize: 14, color: Colors.black),
                    ),
                    const SizedBox(height: 16),
                    const Row(
                      children: [
                        Text(
                          'Colour: ',
                          style: TextStyle(
                              color: Color(0xff7B7789),
                              fontWeight: FontWeight.w400),
                        ),
                        SizedBox(
                          width: 4,
                        ),
                        Text(
                          'Periwinkle',
                          style: TextStyle(
                              color: Colors.black, fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        ColorOption(color: Colors.blue[200]!, isSelected: true),
                        ColorOption(color: Colors.pink[200]!),
                        ColorOption(color: Colors.purple[200]!),
                      ],
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    const PriceDisplay(
                        currentPrice: 999,
                        originalPrice: 6999,
                        discountPercentage: 33),
                    // const Text(
                    //   '₹ 9,999.00',
                    //   style:
                    //       TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                    // ),
                    // const SizedBox(height: 16),

                    const SizedBox(height: 16),

                    const QuantitySelector(),
                    const SizedBox(height: 16),

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _buildFeature(
                                Icons.check_circle_outline, '2-year warranty'),
                            _buildFeature(Icons.local_shipping_outlined,
                                'Express Shipping'),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _buildFeature(Icons.check_circle_outline,
                                'Tested for Perfection'),
                            _buildFeature(Icons.privacy_tip_outlined,
                                'Discreet Delivery'),
                          ],
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),
                    Text(
                      'Check Delivery',
                      style: AppTextStyles.custom(
                          fontSize: 12,
                          color: Colors.black,
                          fontWeight: FontWeight.w500),
                    ),
                    const SizedBox(height: 8),

                    // To Do Correct this:
                    Container(
                      height: 45,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          const Expanded(
                            child: TextField(
                              decoration: InputDecoration(
                                hintText: 'Pincode',
                                border: InputBorder.none,
                                contentPadding:
                                    EdgeInsets.symmetric(horizontal: 16),
                              ),
                            ),
                          ),
                          Container(
                            height: 45,
                            decoration: const BoxDecoration(
                              border: Border(
                                left: BorderSide(color: AppColors.borderColor),
                              ),
                            ),
                            child: CustomButton(
                              backgroundColor: AppColors.primaryColor,
                              title: 'Check',
                              onTap: () {},
                              height: 45,
                              // borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: CustomButton(
                            backgroundColor: AppColors.primaryColor,
                            title: 'Add to Cart',
                            onTap: () {},
                            height: 45,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                  ],
                ),
              ),
              Divider(
                height: 20,
                thickness: 1,
                color: Colors.grey.shade300,
              ),
              const SizedBox(
                height: 20,
              ),
              const ProductFeatureWidget()
            ],
          ),
        ]))));
  }
}

Widget _buildFeature(IconData icon, String text) {
  return Row(
    children: [
      Icon(
        icon,
        size: 20,
        color: Colors.grey.shade700,
      ),
      const SizedBox(width: 4),
      Text(text,
          style: AppTextStyles.custom(
              fontSize: 10,
              color: Colors.grey.shade700,
              fontWeight: FontWeight.w500)),
    ],
  );
}

class ColorOption extends StatelessWidget {
  final Color color;
  final bool isSelected;

  const ColorOption({super.key, required this.color, this.isSelected = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.all(2),
      height: 30,
      width: 30,
      decoration: BoxDecoration(
        shape: BoxShape.rectangle,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(
          color: isSelected ? AppColors.primaryColor : Colors.transparent,
          width: 2,
        ),
      ),
      child: Container(
        height: 24,
        width: 24,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4),
          shape: BoxShape.rectangle,
          color: color,
        ),
      ),
    );
  }
}

class QuantitySelector extends StatelessWidget {
  const QuantitySelector({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: Get.width * 0.3,
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.borderColor),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.remove),
            onPressed: () {},
          ),
          const Spacer(),
          Text(
            '1',
            style: AppTextStyles.custom(
                fontSize: 16, color: Colors.black, fontWeight: FontWeight.w500),
          ),
          const Spacer(),
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}

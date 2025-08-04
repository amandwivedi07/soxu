import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:shopify_flutter/models/src/product/product.dart';
import 'package:shopify_flutter/models/src/shopify_user/shopify_user.dart';
import 'package:shopify_flutter/shopify/src/shopify_auth.dart';
import 'package:shopify_flutter/shopify/src/shopify_store.dart';
import 'package:soxu/home/widget/header_widget.dart';
import 'package:soxu/home/widget/might_like_this.dart';
import 'package:soxu/home/widget/product_card.dart';
import 'package:soxu/shopify_auth.dart';
import 'package:soxu/utils/app_colors.dart';
import 'package:soxu/utils/app_images.dart';
import 'package:soxu/utils/dimensions.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final shopifyAuth = ShopifyAuth.instance;

  List<Product> products = [];
  bool _isLoading = false;

  ShopifyUser? shopifyUser;
  String kUserEmail = 'aman07@gmail.com';
  String kUserPassword = 'Aman123@';
  Future<void> _register() async {
    try {
      final createdUser = await shopifyAuth.createUserWithEmailAndPassword(
        email: kUserEmail,
        password: kUserPassword,
        firstName: 'Aman',
        lastName: 'Dwivedi',
        phone: '+917272803131',
        acceptsMarketing: true,
      );
      setState(() {
        shopifyUser = createdUser;
      });
      Get.snackbar('Success', 'Account created successfully');
      // showSnackbar('Account created successfully');
    } catch (e) {
      if (!mounted) return;
      Get.snackbar('Error', e.toString());
      // showSnackbar(e.toString());
      debugPrint(e.toString());
    }
  }

  Future<void> _fetchAllProducts() async {
    try {
      setState(() {
        _isLoading = true;
        products = [];
      });
      final shopifyStore = ShopifyStore.instance;
      final bestSellingProducts = await shopifyStore.getNProducts(10);
      if (mounted) {
        setState(() {
          products = bestSellingProducts ?? [];
          _isLoading = false;
        });
      }
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    final ShopifyAuthService authService = ShopifyAuthService();
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const HeaderWidget(),
              // ElevatedButton(
              //     onPressed: _register, child: const Text('Register')),
              ElevatedButton(
                  onPressed: () {
                    authService.initiateShopifyLogin(context);
                    // _fetchAllProducts();
                    // _register();
                  },
                  child: const Text('Login')),
              Stack(
                children: [
                  Image.asset(
                    AppImages.homeHeader,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: 500,
                  ),
                  Positioned(
                    bottom: 10,
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'comfort &',
                            style: TextStyle(
                                fontSize: 24,
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 0.25),
                          ),
                          const Text(
                            'protection',
                            style: TextStyle(
                                fontSize: 40,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 0.25,
                                color: Colors.white),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Fresh and, sost intimate care that sets\n the mood—every day.',
                            style: TextStyle(
                                fontSize: 14,
                                color: Colors.white,
                                letterSpacing: 0.25,
                                fontWeight: FontWeight.w400),
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              foregroundColor: AppColors.primaryColor,
                              backgroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: const Text('Discover More'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: 8,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    Row(
                      children: [
                        const Text(
                          'Always discreet packaging',
                          style: TextStyle(
                              fontSize: 14,
                              color: AppColors.primaryColor,
                              letterSpacing: 0.35,
                              fontWeight: FontWeight.w500),
                        ),
                        const SizedBox(
                          width: 8,
                        ),
                        Image.asset(AppImages.starIcon, height: 18, width: 18),
                        const SizedBox(
                          width: 8,
                        ),
                        const Text(
                          '100% body safe',
                          style: TextStyle(
                              fontSize: 14,
                              color: AppColors.primaryColor,
                              letterSpacing: 0.35,
                              fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Column(
                      children: [
                        Row(
                          children: [
                            _buildFeatureItem(
                                AppImages.trueIcon,
                                'Discreet\nPackaging',
                                'We make sure the\ndelivery is done quietly'),
                            const SizedBox(width: 4),
                            _buildFeatureItem(
                                AppImages.discreetIcon,
                                '100% body\nsafe',
                                'We make sure the\ndelivery is done quietly'),
                          ],
                        )
                      ],
                    ),
                    const SizedBox(
                      height: 24,
                    ),
                    Column(
                      children: [
                        Row(
                          children: [
                            _buildFeatureItem(
                                AppImages.warrantyIcon,
                                'Doctor\napproved',
                                'We make sure the\ndelivery is done quietly'),
                            const SizedBox(width: 4),
                            _buildFeatureItem(
                                AppImages.moneybackIcon,
                                'Money-back\nguarantee',
                                'We make sure the\ndelivery is done quietly'),
                          ],
                        )
                      ],
                    ),
                    const SizedBox(
                      height: 24,
                    ),
                  ],
                ),
              ),
              Image.asset(
                AppImages.video,
                height: 300,
                width: Get.width,
                fit: BoxFit.cover,
              ),
              const SizedBox(
                height: 24,
              ),
              Padding(
                padding: Dimensions.pagePadding,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text("Coming Soon",
                            style: TextStyle(
                                fontSize: 22,
                                color: AppColors.blackColor,
                                letterSpacing: 0.25,
                                fontWeight: FontWeight.w500)),
                        InkWell(
                            onTap: () {},
                            child: Container(
                              height: 52,
                              decoration: BoxDecoration(
                                color: AppColors.whiteColor,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Text(
                                "View all",
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            )),
                      ],
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      height: 342, // Adjust this height as needed
                      child: ListView.builder(
                        primary: false,
                        shrinkWrap: true,
                        scrollDirection: Axis.horizontal,
                        itemCount: 5, // Adjust the number of items as needed
                        itemBuilder: (context, index) {
                          return const Padding(
                            padding: EdgeInsets.only(right: 16),
                            child: ProductCard(),
                          );
                        },
                      ),
                    ),
                    const SizedBox(
                      height: 24,
                    ),
                    const MightLikeThis()
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeatureItem(String image, String title, String description) {
    return Container(
      height: 140,
      width: Get.width * 0.4,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      margin: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(image, height: 24, width: 24),
          const SizedBox(height: 4),
          Text(
            title,
            style: const TextStyle(
                fontSize: 14,
                color: Colors.black,
                fontWeight: FontWeight.w500,
                letterSpacing: 0.25),
          ),
          const SizedBox(height: 4),
          Text(
            description,
            style: TextStyle(
                fontSize: 12, color: Colors.grey.shade900, wordSpacing: 0.25),
          ),
        ],
      ),
    );
  }
}

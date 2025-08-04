import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:soxu/profile/view/about_us_view.dart';
import 'package:soxu/utils/app_colors.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  Widget _buildQuickLink(String title) {
    return Column(
      children: [
        const Icon(Icons.circle_outlined, size: 30),
        const SizedBox(height: 5),
        Text(title),
      ],
    );
  }

  Widget _buildSection(String title, Map<String, VoidCallback> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: Colors.grey[200], // Light grey background
          ),
          child: Column(
            children: items.entries
                .map((entry) => ListTile(
                      onTap: entry.value,
                      title: Text(entry.key),
                      trailing: const Icon(Icons.chevron_right),
                    ))
                .toList(),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Header
              Container(
                padding: const EdgeInsets.all(16),
                color: Colors.white,
                child: const Column(
                  children: [
                    CircleAvatar(
                      radius: 40,
                      backgroundColor: Colors.deepOrange,
                      child: Text(
                        'JD',
                        style: TextStyle(fontSize: 24, color: Colors.white),
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'John D. Ipsum',
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      'johndipsum@gmail.com',
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ),
              // Quick Links
              Container(
                padding: const EdgeInsets.symmetric(vertical: 16),
                color: Colors.white,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildQuickLink('Orders'),
                    _buildQuickLink('Returns'),
                    _buildQuickLink('Wishlist'),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              // Sections
              _buildSection('Account', {
                'Profile Detail': () {},
                'Privacy & Settings': () {},
                'My Devices': () {},
                'Reminders': () {},
              }),
              const SizedBox(height: 16),
              _buildSection('E-commerce', {
                'Shipping Address': () {},
                'Payment': () {},
                'Return Policy': () {},
                'More': () {},
              }),
              _buildSection('Legal Guidelines', {
                'Content Policy': () {},
                'Privacy Policy': () {},
                'User Agreement': () {},
                'Acknowledgement': () {},
              }),
              const SizedBox(height: 16),
              _buildSection('Support', {
                'About Us': () {
                  Get.to(() => const AboutUsView());
                },
                'Help Center': () {},
                'Report an Issue': () {},
                'Build Information': () {},
              }),
              // Logout Button
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: ElevatedButton(
                  onPressed: () {
                    // Implement logout functionality
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey.shade300,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 12.0),
                        child: Icon(Icons.logout, color: AppColors.blackColor),
                      ),
                      Text('Logout',
                          style: TextStyle(color: AppColors.blackColor)),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

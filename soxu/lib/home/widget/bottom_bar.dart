import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:soxu/bot/view/bot_view.dart';
import 'package:soxu/home/controller/bottom_bar_controller.dart';
import 'package:soxu/home/view/home_view.dart';
import 'package:soxu/profile/view/profile_view.dart';
import 'package:soxu/tracker/view/track_view.dart';
import 'package:soxu/utils/app_images.dart';

class BottomBar extends StatefulWidget {
  const BottomBar({super.key});

  @override
  State<BottomBar> createState() => _BottomBarState();
}

class _BottomBarState extends State<BottomBar> {
  Widget selectedWidget(String icon) {
    return SizedBox(
      height: 52,
      width: 52,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Image.asset(
          icon,
          height: 30,
          width: 30,
        ),
      ),
    );
  }

  Widget unselectedWidget(String icon) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Image.asset(
        icon,
        height: 30,
        width: 30,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> pages = [
      const HomeView(),
      const ChatBotView(),
      const TrackView(),
      const ProfileView()
    ];
    return GetBuilder<BottomBarController>(
      builder: (controller) {
        return Scaffold(
          backgroundColor: Theme.of(context).colorScheme.surface,
          body: pages[controller.page],
          bottomNavigationBar: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  GestureDetector(
                    onTap: () {
                      controller.updatePage(0);
                    },
                    child: controller.page == 0
                        ? selectedWidget(AppImages.storeSelectedIcon)
                        : unselectedWidget(AppImages.storeUnselectedIcon),
                  ),
                  GestureDetector(
                    onTap: () {
                      controller.updatePage(1);
                    },
                    child: controller.page == 1
                        ? selectedWidget(AppImages.botSelectedIcon)
                        : unselectedWidget(AppImages.botUnselectedIcon),
                  ),
                  GestureDetector(
                    onTap: () {
                      controller.updatePage(2);
                    },
                    child: controller.page == 2
                        ? selectedWidget(AppImages.trackSelectedIcon)
                        : unselectedWidget(AppImages.trackUnselectedIcon),
                  ),
                  GestureDetector(
                    onTap: () {
                      controller.updatePage(3);
                    },
                    child: controller.page == 3
                        ? selectedWidget(AppImages.profileSelectedIcon)
                        : unselectedWidget(AppImages.profileUnselectedIcon),
                  ),
                ],
              ),
              const SizedBox(height: 30),
            ],
          ),
        );
      },
    );
  }
}

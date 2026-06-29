import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:bsys_hr_app/controller/loginandconsetting_controller.dart';

import '../widget/loginandserversetting/custombuttonappbar.dart';

class LoginAndServerSettingMainScreen extends StatelessWidget {
  const LoginAndServerSettingMainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(LoginAndConnSettingMainScreenController());
    return GetBuilder<LoginAndConnSettingMainScreenController>(
      builder: (controller) => Scaffold(
        bottomNavigationBar: BottomAppBar(
          height: 100,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              ...List.generate(
                controller.listPages.length,
                (index) => Row(
                  children: [
                    CustomButtonAppBar(
                      onPressed: () {
                        controller.changePage(index);
                      },
                      buttonText: controller.bottomAppBarButton[index]['text'],
                      buttonIcon: controller.bottomAppBarButton[index]['icon'],
                      active: controller.currentPage == index ? true : false,
                    )
                  ],
                ),
              )
            ],
          ),
        ),
        body: controller.listPages.elementAt(controller.currentPage),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controller/home_controller.dart';
import '../../core/functions/alertappexit.dart';

import '../widget/home/custom_drawer.dart';
import '../widget/home/home_report_gridview.dart';
import '../widget/home/home_services_container.dart';
import '../widget/home/title_text.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    HomeController controller = Get.put(HomeController());
    return Scaffold(
      key: controller.scaffoldKey,
      appBar: AppBar(
        //"40": "الرئيسية",
        title: Text("40".tr),
      ),
      drawer: const CustomDrawer(),
      body: PopScope(
        canPop: false,
        onPopInvoked: (didPop) async {
          alertExitApp();
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 15),
          child: ListView(
            children: [
              const SizedBox(height: 10),
              //"46": "الخدمات",
              TitleText(titleText: "46".tr),
              const SizedBox(height: 20),
              const ServicesContainer(),
              const SizedBox(height: 35),
              const Divider(height: 10, thickness: 2),
              const SizedBox(height: 15),
              // "49": "التقارير",
              TitleText(titleText: "49".tr),
              const SizedBox(height: 30),
              const ReportGridView(),
            ],
          ),
        ),
      ),
    );
  }
}

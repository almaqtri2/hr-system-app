import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:bsys_hr_app/controller/test_controller.dart';

import 'widget/public_widget/handlingdataview.dart';

class TestView extends StatelessWidget {
  const TestView({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(TestController());
    return Scaffold(
        appBar: AppBar(
          title: const Text("Test"),
        ),
        body: GetBuilder<TestController>(builder: (controller) {
          return HandlingDataView(
              statusRequest: controller.statusRequest,
              widget: ListView.builder(
                  itemCount: controller.data.length,
                  itemBuilder: (context, index) {
                    return Text("${controller.data[index]['PermName']}");
                  }));
        }));
  }
}

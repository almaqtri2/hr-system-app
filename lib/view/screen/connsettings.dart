import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:bsys_hr_app/view/widget/public_widget/handlingdataview.dart';

import '../../controller/connection_settings_controller.dart';
import '../widget/public_widget/custom_button.dart';
import '../widget/public_widget/customtextformfield.dart';
import '../widget/public_widget/logo.dart';
import '../../core/functions/alertappexit.dart';
import '../../core/functions/validinput.dart';

class ConnectionSettings extends StatelessWidget {
  const ConnectionSettings({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(ConnectionSettingsController());
    return Scaffold(
      appBar: AppBar(
        //"24": "اعدادات الاتصال\n بقاعدة البيانات",
        title: Text("24".tr),
        toolbarHeight: 100,
      ),
      body: PopScope(
        canPop: false,
        onPopInvoked: (didPop) async {
          alertExitApp();
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 40),
          child: GetBuilder<ConnectionSettingsController>(
            builder: (controller) => HandlingDataRequest(
              statusRequest: controller.statusRequest,
              widget: Form(
                key: controller.formstate,
                child: ListView(
                  children: [
                    const Logo(),
                    const SizedBox(
                      height: 10,
                    ),
                    CustomTextFormField(
                      valid: (val) {
                        return validInput(val!, 10, 100);
                      },
                      // "25": "رابط واسم السيرفر",
                      // "26": "ادخل رابط واسم السيرفر",
                      labelText: "25".tr,
                      hintText: "26".tr,
                      icon: Icons.dataset_linked,
                      textController: controller.serverLink,
                      textDirection: TextDirection.ltr,
                    ),
                    CustomTextFormField(
                      valid: (val) {
                        return validInput(val!, 3, 20);
                      },
                      //"27": "قاعدة البيانات",
                      // "28": "ادخل اسم قاعدة البيانات",
                      labelText: "27".tr,
                      hintText: "28".tr,
                      icon: Icons.dataset,
                      textController: controller.dbName,
                      textDirection: TextDirection.ltr,
                    ),
                    CustomTextFormField(
                      valid: (val) {
                        return validInput(val!, 1, 20);
                      },
                      //"29": "اسم المستخدم لقاعدة البيانات",
                      // "30": "ادخل اسم المستخدم لقاعدة البيانات",
                      labelText: "29".tr,
                      hintText: "30".tr,
                      icon: Icons.person_2_outlined,
                      textController: controller.dbUsername,
                      textDirection: TextDirection.ltr,
                    ),
                    GetBuilder<ConnectionSettingsController>(
                      builder: (controller) => CustomTextFormField(
                        obscureText: controller.isShow,
                        onTapIcon: controller.showPassword,
                        valid: (val) {
                          return validInput(val!, 3, 20);
                        },
                        //"7": "كلمة المرور",
                        // "8": "ادخل كلمة المرور",
                        labelText: "7".tr,
                        hintText: "8".tr,
                        icon: Icons.lock_outline,
                        textController: controller.dbPassword,
                        textDirection: TextDirection.ltr,
                      ),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    CustomButton(
                      onPressed: () async {
                        await controller.testConnect();
                        // controller.goToHome();
                      },
                      //"31": "فحص الاتصال",
                      buttonText: "31".tr,
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

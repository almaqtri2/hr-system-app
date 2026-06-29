import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:bsys_hr_app/core/functions/validinput.dart';

import '../../controller/login_controller.dart';
import '../widget/public_widget/custom_button.dart';
import '../widget/public_widget/customtextformfield.dart';
import '../widget/public_widget/handlingdataview.dart';
import '../widget/public_widget/logo.dart';
import '../../core/functions/alertappexit.dart';
import '../widget/login/signincustombodytext.dart';
import '../widget/login/signincustomtitle.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(LoginController());
    return Scaffold(
      appBar: AppBar(
        //"2": "تسجيل الدخول",
        title: Text("2".tr),
      ),
      body: PopScope(
        canPop: false,
        onPopInvoked: (didPop) async {
          alertExitApp();
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 40),
          child: GetBuilder<LoginController>(
            builder: (controller) => HandlingDataRequest(
              statusRequest: controller.statusRequest,
              widget: Form(
                key: controller.formstate,
                child: ListView(
                  children: [
                    const Logo(),
                    //"3": "مرحباً بك",
                    SignInCustomTextTitle(
                      titleText: "3".tr,
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    //"4": "تسجيل الدخول باستخدام اسم المستخدم وكلمة المرور",
                    SignInCustomTextBody(bodyText: "4".tr),
                    const SizedBox(
                      height: 50,
                    ),
                    CustomTextFormField(
                      valid: (val) {
                        return validInput(val!, 3, 20);
                      },
                      //"5": "اسم المستخدم",
                      // "6": "ادخل اسم المستخدم",
                      labelText: "5".tr,
                      hintText: "6".tr,
                      icon: Icons.person_2_outlined,
                      textController: controller.userName,
                    ),
                    GetBuilder<LoginController>(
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
                        textController: controller.password,
                        onFieldSubmitted: (value) {
                          controller.testConnect();
                        },
                      ),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    CustomButton(
                      onPressed: () {
                        controller.testConnect();
                      },
                      //"2": "تسجيل الدخول",
                      buttonText: "2".tr,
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

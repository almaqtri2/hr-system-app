import 'package:bsys_hr_app/controller/forget_passwored_controller.dart';
import 'package:bsys_hr_app/view/widget/login/signincustombodytext.dart';
import 'package:bsys_hr_app/view/widget/login/signincustomtitle.dart';
import 'package:bsys_hr_app/view/widget/public_widget/handlingdataview.dart';
import 'package:bsys_hr_app/view/widget/public_widget/logo.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/functions/validinput.dart';
import '../widget/public_widget/custom_button.dart';
import '../widget/public_widget/customtextformfield.dart';

class ForgetPasswored extends StatelessWidget {
  const ForgetPasswored({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(ForgetPassworedController());
    return Scaffold(
      appBar: AppBar(
        //  "110": "إعادة تعيين كلمة المرور",
        title: Text("110".tr),
      ),
      body: Container(
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 40),
        child: GetBuilder<ForgetPassworedController>(
          builder: (controller) => HandlingDataRequest(
            statusRequest: controller.statusRequest,
            widget: Form(
              key: controller.formstate,
              child: ListView(
                children: [
                  const Logo(),
                  // "111": "التحقق من البريد الإلكتروني",
                  SignInCustomTextTitle(
                    titleText: "111".tr,
                  ),
                  const SizedBox(
                    height: 30,
                  ),
                  // "116": "الرجاء إدخال عنوان بريدك الإلكتروني لتلقي رمز التحقق",
                  SignInCustomTextBody(bodyText: "116".tr),
                  const SizedBox(
                    height: 50,
                  ),
                  CustomTextFormField(
                    valid: (val) {
                      return validInput(val!, 3, 70);
                    },
                    // "112": "البريد الإلكتروني",
                    // "113": "ادخل البريد الإلكتروني",
                    labelText: "112".tr,
                    hintText: "113".tr,
                    icon: Icons.email_outlined,
                    textController: controller.email,
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  CustomButton(
                    onPressed: () {
                      controller.checkEmail();
                    },
                    // "114": "تحقق",
                    buttonText: "114".tr,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

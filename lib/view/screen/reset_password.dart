import 'package:bsys_hr_app/controller/reset_password_controller.dart';
import 'package:bsys_hr_app/core/functions/validinput.dart';
import 'package:bsys_hr_app/view/widget/login/signincustombodytext.dart';
import 'package:bsys_hr_app/view/widget/login/signincustomtitle.dart';
import 'package:bsys_hr_app/view/widget/public_widget/custom_button.dart';
import 'package:bsys_hr_app/view/widget/public_widget/customtextformfield.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../widget/public_widget/logo.dart';

class ResetPassword extends StatelessWidget {
  const ResetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    ResetPasswordController controller = Get.put(ResetPasswordController());
    return Scaffold(
      appBar: AppBar(
        // "110": "إعادة تعيين كلمة المرور",
        title: Text("110".tr),
      ),
      body: Container(
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 40),
        child: Form(
          key: controller.formstate,
          child: ListView(
            children: [
              const Logo(),
              //"119": "كلمة المرور الجديدة",
              SignInCustomTextTitle(
                titleText: "119".tr,
              ),
              const SizedBox(
                height: 30,
              ),
              //"120": "الرجاء إدخال كلمة المرور الجديدة",
              SignInCustomTextBody(bodyText: "120".tr),
              const SizedBox(
                height: 50,
              ),
              GetBuilder<ResetPasswordController>(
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
                  icon: controller.isShow == true
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                  textController: controller.password,
                  onFieldSubmitted: (value) {
                    // controller.testConnect();
                  },
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              GetBuilder<ResetPasswordController>(
                builder: (controller) => CustomTextFormField(
                  obscureText: controller.isConfirmShow,
                  onTapIcon: controller.showConfirmPassword,
                  valid: (val) {
                    return validInput(val!, 3, 20);
                  },
                  // "121": "تأكيد كلمة المرور",
                  // "122": "أدخل تأكيد كلمة المرور",
                  labelText: "121".tr,
                  hintText: "122".tr,
                  icon: controller.isConfirmShow == true
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                  textController: controller.confirmPassword,
                  onFieldSubmitted: (value) {
                    // controller.testConnect();
                  },
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              CustomButton(
                onPressed: () {
                  controller.resetPassword();
                },
                // "123": "حفظ",
                buttonText: "123".tr,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:bsys_hr_app/controller/verfiy_code_controller.dart';
import 'package:bsys_hr_app/core/constant/color.dart';
import 'package:bsys_hr_app/view/widget/login/signincustombodytext.dart';
import 'package:bsys_hr_app/view/widget/login/signincustomtitle.dart';
import 'package:bsys_hr_app/view/widget/public_widget/handlingdataview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:get/get.dart';

import '../widget/public_widget/logo.dart';

class VerfiyCode extends StatelessWidget {
  const VerfiyCode({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(VerfiyCodeController());
    return Scaffold(
      appBar: AppBar(
        // "115": "رمز التحقق",
        title: Text("115".tr),
      ),
      body: Container(
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 40),
        child: GetBuilder<VerfiyCodeController>(
          builder: (controller) => HandlingDataRequest(
            statusRequest: controller.statusRequest,
            widget: ListView(
              children: [
                const Logo(),
                // "117": "التحقق من الرمز",
                SignInCustomTextTitle(
                  titleText: "117".tr,
                ),
                const SizedBox(
                  height: 30,
                ),
                // "118": "الرجاء إدخال الرمز الرقمي المرسل إليك",
                SignInCustomTextBody(bodyText: "118".tr),
                const SizedBox(
                  height: 50,
                ),
                OtpTextField(
                  alignment: Alignment.center,
                  autoFocus: true,
                  obscureText: true,
                  numberOfFields: 5,
                  borderColor: AppColor.primaryColor,
                  fieldWidth: 50,
                  keyboardType: TextInputType.number,
                  // enabledBorderColor: AppColor.primaryColor,
                  focusedBorderColor: AppColor.primaryColor,
                  borderRadius: BorderRadius.circular(15),
                  showFieldAsBox: true,
                  // onCodeChanged: (String code) {},
                  onSubmit: (String verficationCode) async {
                    await controller.checkCode(verficationCode);
                  },
                ),
                const SizedBox(
                  height: 30,
                ),
                InkWell(
                  onTap: controller.reSendCode,
                  child: Center(
                    child: Text(
                      // "126": "إعادة إرسال رمز التحقق",
                      "126".tr,
                      style: const TextStyle(
                          color: AppColor.primaryColor, fontSize: 20),
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

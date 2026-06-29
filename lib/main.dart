import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:bsys_hr_app/view/binding.dart';
import 'core/localization/change_language.dart';
import 'core/localization/translation.dart';
import 'core/services/services.dart';
import 'routs.dart';
// import 'view/screen/login.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initialServices();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    ChangeLanguage controller = Get.put(ChangeLanguage());
    return GetMaterialApp(
      translations: AppTranslastion(),
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      locale: controller.localeLang,
      theme: controller.appTheme,
      initialBinding: AppBinding(),
      getPages: routes,
    );
  }
}

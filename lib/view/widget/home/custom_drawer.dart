import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:bsys_hr_app/controller/home_controller.dart';

import '../../../core/constant/appimage.dart';
import '../../../core/constant/color.dart';
import '../../../core/constant/routes.dart';
import '../../../data/datasource/static/home_drawer_list.dart';
import 'drawer_empinfo_and_logo.dart';
import 'drawer_expansiontile.dart';

class CustomDrawer extends GetView<HomeController> {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 340,
      child: Scaffold(
        appBar: AppBar(
          //"41": "تطبيق الموارد البشرية",
          title: Text("41".tr),
          centerTitle: false,
          actions: [
            IconButton(
                onPressed: () {
                  controller.closeDrawers();
                },
                icon: const Icon(Icons.close)),
          ],
        ),
        body: SizedBox(
          width: double.infinity,
          child: ListView(
            padding: const EdgeInsets.only(
              bottom: 20,
            ),
            children: [
              const DrawerEmpInfoAndLogo(),
              ListView.builder(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: drawerExpansiontile.length,
                itemBuilder: (context, index) => DrawerExpansiontile(
                    expansionTileTitle: drawerExpansiontile[index]
                            ['ExpansiontileTitle']
                        .toString()
                        .tr,
                    leadingSvgPath: drawerExpansiontile[index]
                        ['leadingSvgPath'],
                    children: drawerExpansiontile[index]['children']),
              ),
              ListTile(
                // "110": "إعادة تعيين كلمة المرور",
                title: Text(
                  "110".tr,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                leading: SvgPicture.asset(
                  height: 40,
                  AppImage.changePassword,
                  colorFilter: const ColorFilter.mode(
                      AppColor.primaryColor, BlendMode.srcIn),
                ),
                onTap: () {
                  Get.toNamed(AppRoute.forgetPassword);
                },
              ),
              ListTile(
                //"58": "تسجيل الخروج",
                title: Text(
                  "58".tr,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                leading: SvgPicture.asset(
                  height: 40,
                  AppImage.out,
                  colorFilter: const ColorFilter.mode(
                      AppColor.primaryColor, BlendMode.srcIn),
                ),
                onTap: () {
                  Get.offAllNamed(AppRoute.loginAndServerSetting);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:bsys_hr_app/core/class/crud.dart';

import '../../../linkapi.dart';

class TestData {
  Crud crud;
  TestData(this.crud);
  getData() async {
    var response = await crud.postData(AppApiLinkes.test, {
      "servername": "BSYSSERVER2\\BSYS",
      "dbname": "TA_2025_100",
      "dbusername": "sa",
      "dbpass": "bsys123456"
    });
    return response.fold((l) => l, (r) => r);
  }
}

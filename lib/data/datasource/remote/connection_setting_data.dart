import 'package:bsys_hr_app/core/class/crud.dart';
import '../../../linkapi.dart';

class ConnectionSettingData {
  Crud crud;
  ConnectionSettingData(this.crud);
  postData(String serverName, String dbName, String dbUsername,
      String dbPass) async {
    var response = await crud.postData(AppApiLinkes.checkConnection, {
      "servername": serverName,
      "dbname": dbName,
      "dbusername": dbUsername,
      "dbpass": dbPass,
    });
    return response.fold((l) => l, (r) => r);
  }
}

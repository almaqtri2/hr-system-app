import 'package:bsys_hr_app/core/class/crud.dart';
import '../../../linkapi.dart';

class LoginData {
  Crud crud;
  LoginData(this.crud);
  postData(String serverName, String dbName, String dbUsername, String dbPass,
      String username, String pass) async {
    var response = await crud.postData(AppApiLinkes.login, {
      "servername": serverName,
      "dbname": dbName,
      "dbusername": dbUsername,
      "dbpass": dbPass,
      "username": username,
      "pass": pass,
    });
    return response.fold((l) => l, (r) => r);
  }
}

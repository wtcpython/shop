import 'package:shop/constants/index.dart';
import 'package:shop/utils/dio_request.dart';
import 'package:shop/viewmodels/user.dart';

Future<UserInfo> loginAPI(Map<String, dynamic> data) async {
  return UserInfo.fromJSON(
    await dioRequest.post(HttpConstants.login, data: data),
  );
}

Future<UserInfo> getUserProfileAPI() async {
  return UserInfo.fromJSON(await dioRequest.get(HttpConstants.userProfile));
}

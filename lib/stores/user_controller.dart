import 'package:get/get.dart';
import 'package:shop/viewmodels/user.dart';

class UserController extends GetxController {
  Rx<UserInfo> userInfo = UserInfo.fromJSON({}).obs;

  void updateUserInfo(UserInfo info) {
    userInfo.value = info;
    update();
  }
}

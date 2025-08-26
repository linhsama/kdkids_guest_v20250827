import '../consts/consts.dart';
import 'camera_controller.dart';
import '../services/api_services.dart';
import '../views/auth_screen/login_screen.dart';
import '../views/splash_screen/splash_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthController extends GetxController {
  var isLoading = false.obs;
  var obscureText = true.obs;
  var usernameController = TextEditingController();
  var passwordController = TextEditingController();
  var fullnameController = TextEditingController();
  var controller = Get.put(CameraController());
  var qrcode;
  // login method

  loginMethod({required context}) async {
    var data = {
      'username': usernameController.text,
      'password': passwordController.text,
      'info_device': controller.devicesId
    };
    await ApiServices().apiLogin(data: data, context: context);
  }

  // register method
  registerMethod({required context}) {}

  // storing data method
  storeUserData({required context}) async {}

  //sign out method
  signOutMethod({required context}) async {
    var prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
    // VxToast.show(context, msg: 'Logout successull', textColor: redColor);

    Future.delayed(const Duration(milliseconds: 2000), () {
      Get.offAll(() => const LoginScreen());
    });
  }
}

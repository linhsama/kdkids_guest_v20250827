import 'dart:convert';
import 'package:http/http.dart' as http;
import '../consts/consts.dart';
import '../controllers/auth_controller.dart';
import '../controllers/camera_controller.dart';
import '../models/rtsp_model.dart';
import '../views/auth_screen/disconnect_screen.dart';
import '../views/auth_screen/lock_screen.dart';
import '../views/auth_screen/login_screen.dart';
import '../views/home_screen/home.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ApiServices {
  var urlBlock1 = 'http://kdkids.ddns.net/kdkids_demo/';
  var urlBlock2 = 'http://kdkids.ddns.net/kdkids_demo/admin';
  var urlDashboard = 'http://kdkids.ddns.net/kdkids_demo/api/guest/tab0.php';
  var urlLogin = 'http://kdkids.ddns.net/kdkids_demo/api/guest/login.php';
  var urlCheck = 'http://kdkids.ddns.net/kdkids_demo/api/guest/check.php';
  var urlQr = 'http://kdkids.ddns.net/kdkids_demo/api/guest/download_qr.php';
  var urlLogout = 'http://kdkids.ddns.net/kdkids_demo/api/guest/msg_logout.php';

  getData() async {
    Uri url = Uri.parse(urlLogin);
    var res = await http.get(url);
    try {
      if (res.statusCode == 200) {
        var data = RtspModel.fromJson(jsonDecode(res.body));
        return data;
      } else {
        debugPrint('Error during connection');
      }
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  apiCheck({required req, required context}) async {
    Uri url = Uri.parse(urlCheck);
    var res = await http
        .post(url, body: req)
        .timeout(
          const Duration(seconds: 30),
          onTimeout: () {
            // Time has run out, do what you wanted to do.
            Get.offAll(() => const DisconnectScreen());
            return http.Response(
              'Error',
              408,
            ); // Request Timeout response status code
          },
        );
    debugPrint(url.toString());
    var data = (res.body);
    debugPrint(data.toString());

    debugPrint('apiCheck');

    try {
      if (res.statusCode == 200) {
        var data = jsonDecode(res.body) as Map<String, dynamic>;
        debugPrint(data.toString());
        try {
          if (data['id_msg'] == '-1') {
            Get.offAll(() => const LockScreen());
            return;
          }
          var prefs = await SharedPreferences.getInstance();
          prefs.setString('id_msg', data['id_msg']).then((value) async {
            var controller = Get.put(CameraController());
            await controller.gettoken();
            Get.to(() => const Home());
          });
        } catch (e) {
          debugPrint(e.toString());
          return;
        }
      } else {
        debugPrint('Error during connection');
        return;
      }
    } catch (e) {
      Get.offAll(() => const LoginScreen());
      debugPrint(e.toString());
      return;
    }
  }

  apiMsgLogout({required req}) async {
    Uri url = Uri.parse(urlLogout);
    var res = await http.post(url, body: req);
    debugPrint(url.toString());
    var data = (res.body);
    debugPrint(data.toString());
    return true;
  }

  apiLogin({required data, required context}) async {
    Uri url = Uri.parse(urlLogin);
    debugPrint(url.toString());
    var res = await http.post(url, body: data);

    debugPrint('login');

    try {
      if (res.statusCode == 200) {
        var data = jsonDecode(res.body) as Map<String, dynamic>;
        debugPrint(data.toString());
        try {
          var prefs = await SharedPreferences.getInstance();
          prefs
              .setString('id_msg', data['id_msg'])
              .then(
                (value) => prefs
                    .setString('id_tre_em_1', data['id_tre_em_1'])
                    .then(
                      (value) => prefs
                          .setString('id_tre_em_2', data['id_tre_em_2'])
                          .then(
                            (value) => prefs
                                .setString('username', username)
                                .then(
                                  (value) => prefs
                                      .setString('password', password)
                                      .then(
                                        (value) => prefs
                                            .setString('token', data['token'])
                                            .then(
                                              (value) => prefs
                                                  .setString(
                                                    'ten_lop_1',
                                                    data['ten_lop_1'],
                                                  )
                                                  .then(
                                                    (value) => prefs
                                                        .setString(
                                                          'ten_lop_2',
                                                          data['ten_lop_2'],
                                                        )
                                                        .then(
                                                          (value) => prefs
                                                              .setString(
                                                                'ten_day_du_1',
                                                                data['ten_day_du_1'],
                                                              )
                                                              .then(
                                                                (value) => prefs
                                                                    .setString(
                                                                      'ten_day_du_2',
                                                                      data['ten_day_du_2'],
                                                                    )
                                                                    .then(
                                                                      (
                                                                        value,
                                                                      ) => prefs
                                                                          .setString(
                                                                            'rtsp_1',
                                                                            data['rtsp_1'],
                                                                          )
                                                                          .then(
                                                                            (
                                                                              value,
                                                                            ) => prefs
                                                                                .setString(
                                                                                  'rtsp_2',
                                                                                  data['rtsp_2'],
                                                                                )
                                                                                .then((
                                                                                  value,
                                                                                ) async {
                                                                                  if (data.toString() ==
                                                                                      'account-empty') {
                                                                                    VxToast.show(
                                                                                      context,
                                                                                      msg: 'Thông tin đăng nhập không đúng hoặc tài khoản đang bị khoá',
                                                                                      textColor: redColor,
                                                                                    );
                                                                                    return;
                                                                                  }
                                                                                  if (data.toString() ==
                                                                                      'token-empty') {
                                                                                    VxToast.show(
                                                                                      context,
                                                                                      msg: 'Error token',
                                                                                      textColor: redColor,
                                                                                    );
                                                                                    return;
                                                                                  }

                                                                                  var controller = Get.put(
                                                                                    CameraController(),
                                                                                  );
                                                                                  await controller.gettoken();
                                                                                  Get.to(
                                                                                    () => const Home(),
                                                                                  );
                                                                                }),
                                                                          ),
                                                                    ),
                                                              ),
                                                        ),
                                                  ),
                                            ),
                                      ),
                                ),
                          ),
                    ),
              );
        } catch (e) {
          debugPrint(e.toString());
          VxToast.show(context, msg: '$e', textColor: redColor);
        }
      } else {
        debugPrint('Error during connection');
        VxToast.show(
          context,
          msg: 'Error during connection',
          textColor: redColor,
        );
      }
    } catch (e) {
      VxToast.show(
        context,
        msg: 'Lỗi kết nối. Vui lòng thử lại sau!',
        textColor: redColor,
      );
      return;
    }
  }
}

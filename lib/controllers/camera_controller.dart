import '../consts/consts.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CameraController extends GetxController {
  var id_1 = '';
  var id_2 = '';
  var token = '';
  var rtsp_1 = '';
  var tendaydu_1 = '';
  var tenlop_1 = '';
  var rtsp_2 = '';
  var tendaydu_2 = '';
  var tenlop_2 = '';
  var username = '';
  var password = '';
  var id_msg = '';
  var devicesId = '';
  var cameraOpenedStatus = true;
  RxBool loading = false.obs;
  @override
  void onInit() {
    super.onInit();
    gettoken();
  }

  gettoken() async {
    var prefs = await SharedPreferences.getInstance();
    id_1 = prefs.getString('id_tre_em_1') ?? 'null';
    id_2 = prefs.getString('id_tre_em_2') ?? 'null';
    username = prefs.getString('username') ?? 'null';
    password = prefs.getString('password') ?? 'null';
    token = prefs.getString('token') ?? 'null';
    rtsp_1 = prefs.getString('rtsp_1') ?? 'null';
    tendaydu_1 = prefs.getString('ten_day_du_1') ?? 'null';
    tenlop_1 = prefs.getString('ten_lop_1') ?? 'null';
    rtsp_2 = prefs.getString('rtsp_2') ?? 'null';
    tendaydu_2 = prefs.getString('ten_day_du_2') ?? 'null';
    tenlop_2 = prefs.getString('ten_lop_2') ?? 'null';
    id_msg = prefs.getString('id_msg') ?? 'null';
  }
}

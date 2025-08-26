import '../../consts/consts.dart';
import '../../controllers/auth_controller.dart';
import '../../controllers/camera_controller.dart';
import '../../services/api_services.dart';
import '../auth_screen/login_screen.dart';
import '../../widget_common/bg_widget.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  //
  var controller = Get.put(CameraController());

  @override
  Widget build(BuildContext context) {
    return bgWidget(
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: taikhoan.text.fontFamily(semiBold).color(purpleColor).make(),
        ),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            // profile detail
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  10.widthBox,
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        controller.tendaydu_1.text
                            .fontFamily(semiBold)
                            .color(purpleColor)
                            .make(),
                        5.heightBox,
                        controller.tenlop_1.text.color(purpleColor).make(),
                        5.heightBox,
                        controller.tendaydu_2.text
                            .fontFamily(semiBold)
                            .color(purpleColor)
                            .make(),
                        5.heightBox,
                        controller.tenlop_2.text.color(purpleColor).make(),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                OutlinedButton(
                  onPressed: () => showDialog<String>(
                    barrierDismissible: false, // user must tap button!
                    context: context,
                    builder: (BuildContext context) => AlertDialog(
                      title: const Text('Xác nhận'),
                      content: const Text('Bạn muốn đăng xuất?'),
                      actions: <Widget>[
                        TextButton(
                          onPressed: () => Navigator.pop(context, 'Cancel'),
                          child: const Text('Huỷ'),
                        ),
                        TextButton(
                          child: const Text(
                            'Đăng xuất',
                            style: TextStyle(color: redColor),
                          ),
                          onPressed: () async {
                            var data = {
                              'id_msg': controller.id_msg.toString(),
                              'state_msg': 'Sign Out',
                            };
                            await ApiServices().apiMsgLogout(req: data);
                            await Get.put(AuthController()
                                .signOutMethod(context: context));
                            Navigator.pop(context, 'OK');
                          },
                        ),
                      ],
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: red), backgroundColor: red),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.logout,
                        color: white,
                      ),
                      dangxuat.text.fontFamily(semiBold).color(white).make(),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

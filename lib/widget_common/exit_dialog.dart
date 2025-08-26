import 'dart:io';

import 'package:flutter/services.dart';
import '../consts/consts.dart';
import '../controllers/camera_controller.dart';
import '../services/api_services.dart';
import 'custom_button.dart';

Widget exitDialog({required context}) {
  var controller = Get.put(CameraController());
  return Dialog(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
    child: Obx(
      () => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          10.heightBox,
          "Xác nhận"
              .text
              .fontFamily(semiBold)
              .size(18.0)
              .color(darkFontGrey)
              .make(),
          const Divider(),
          10.heightBox,
          "Bạn muốn đóng ứng dụng?".text.size(16.0).color(darkFontGrey).make(),
          10.heightBox,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              customButton(
                  onPress: () async {
                    var data = {'id_msg': controller.id_msg.toString()};
                    debugPrint('state id_msg ${controller.id_msg.toString()}');
                    controller.loading(true);
                    var res = await ApiServices().apiMsgLogout(req: data);
                    if (res) {
                      controller.loading(false);
                      if (Platform.isAndroid) {
                        SystemNavigator.pop();
                      } else if (Platform.isIOS) {
                        exit(0);
                      }
                    }
                  },
                  color: redColor,
                  textColor: whiteColor,
                  title: 'Đóng'),
              customButton(
                  onPress: () {
                    Navigator.pop(context);
                  },
                  color: blueColor,
                  textColor: whiteColor,
                  title: 'Hủy')
            ],
          ).box.padding(const EdgeInsets.all(12.0)).make(),
          controller.loading == true
              ? const CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation(redColor))
              : Container()
        ],
      ),
    ),
  );
}

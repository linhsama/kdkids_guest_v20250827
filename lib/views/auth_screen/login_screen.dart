import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import '../../consts/consts.dart';
import '../../controllers/auth_controller.dart';
import '../../widget_common/applogo_widget.dart';
import '../../widget_common/custom_button.dart';
import '../../widget_common/custom_textfield.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  var controller = Get.put(AuthController());
  MobileScannerController? scannerController;
  bool isScan = false;

  @override
  void initState() {
    super.initState();
    scannerController = MobileScannerController();
  }

  @override
  void dispose() {
    scannerController?.dispose();
    super.dispose();
  }

  void scanQR() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => Scaffold(
          appBar: AppBar(title: const Text('Quét mã QR')),
          body: MobileScanner(
            controller: scannerController,
            onDetect: (capture) {
              final barcode = capture.barcodes.first;
              if (barcode.rawValue != null) {
                setState(() {
                  controller.qrcode = barcode.rawValue!;
                  isScan = true;
                  login();
                });
                Navigator.pop(context);
              }
            },
          ),
        ),
      ),
    );
  }

  void login() {
    Future.delayed(const Duration(milliseconds: 2000), () async {
      if (isScan && controller.qrcode != null) {
        var parts = controller.qrcode.split("|");
        if (parts.length < 2) {
          VxToast.show(context, msg: 'Mã QR không hợp lệ', textColor: redColor);
          setState(() {
            controller.isLoading(false);
            controller.qrcode = null;
            isScan = false;
          });
          return;
        }
        controller.usernameController.text = parts[0];
        controller.passwordController.text = parts[1];
        if (controller.usernameController.text.isEmpty) {
          VxToast.show(
            context,
            msg: 'Vui lòng nhập tên đăng nhập',
            textColor: redColor,
          );
        } else if (controller.passwordController.text.isEmpty) {
          VxToast.show(
            context,
            msg: 'Vui lòng nhập mật khẩu',
            textColor: redColor,
          );
        } else {
          FocusScope.of(context).requestFocus(FocusNode());
          controller.isLoading(true);
          try {
            await controller.loginMethod(context: context);
          } catch (e) {
            VxToast.show(
              context,
              msg: 'Đăng nhập thất bại: $e',
              textColor: redColor,
            );
            debugPrint("Login error: $e");
          }
          setState(() {
            controller.isLoading(false);
            controller.usernameController.clear();
            controller.passwordController.clear();
            controller.qrcode = null;
            isScan = false;
          });
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Center(
            child: Column(
              children: [
                (context.screenHeight * 0.1).heightBox,
                appLogoWidget(),
                10.heightBox,
                dangnhap.text
                    .fontFamily(semiBold)
                    .fontWeight(FontWeight.bold)
                    .color(purpleColor)
                    .size(18.0)
                    .make(),
                15.heightBox,
                Obx(
                  () =>
                      Column(
                            children: [
                              customTextField(
                                maxLength: 50,
                                obscureText: false,
                                title: tendangnhap,
                                hint: tendangnhapHint,
                                controller: controller.usernameController,
                                keyboardTypes: TextInputType.text,
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  matkhau.text
                                      .color(darkFontGrey)
                                      .fontFamily(semiBold)
                                      .size(16.0)
                                      .make(),
                                  5.heightBox,
                                  TextFormField(
                                    enabled: true,
                                    keyboardType: TextInputType.visiblePassword,
                                    maxLength: 50,
                                    textInputAction: TextInputAction.done,
                                    obscureText: controller.obscureText.value,
                                    controller: controller.passwordController,
                                    maxLines: 1,
                                    decoration: InputDecoration(
                                      suffixIcon:
                                          Icon(
                                            Icons.remove_red_eye,
                                            color: green,
                                          ).onTap(() {
                                            controller.obscureText(
                                              !controller.obscureText.value,
                                            );
                                          }),
                                      hintText: matkhauHint,
                                      hintStyle: const TextStyle(
                                        fontFamily: semiBold,
                                        color: textfieldGrey,
                                      ),
                                      isDense: true,
                                      fillColor: lightGrey,
                                      filled: true,
                                      border: InputBorder.none,
                                      focusedBorder: const OutlineInputBorder(
                                        borderSide: BorderSide(
                                          color: darkFontGrey,
                                        ),
                                      ),
                                    ),
                                  ),
                                  5.heightBox,
                                ],
                              ),
                              Align(
                                alignment: Alignment.centerRight,
                                child: TextButton(
                                  onPressed: () => showDialog<String>(
                                    barrierDismissible: false,
                                    context: context,
                                    builder: (BuildContext context) =>
                                        AlertDialog(
                                          title: const Text('Quên mật khẩu'),
                                          content: const Text(
                                            'Vui lòng liên hệ nhà trường',
                                          ),
                                          actions: [
                                            TextButton(
                                              onPressed: () =>
                                                  Navigator.pop(context, 'OK'),
                                              child: const Text('Đóng'),
                                            ),
                                          ],
                                        ),
                                  ),
                                  child: quenmatkhau.text.make(),
                                ),
                              ),
                              5.heightBox,
                              controller.isLoading.value
                                  ? const CircularProgressIndicator(
                                      valueColor: AlwaysStoppedAnimation(
                                        redColor,
                                      ),
                                    )
                                  : customButton(
                                      onPress: () async {
                                        if (controller
                                            .usernameController
                                            .text
                                            .isEmpty) {
                                          VxToast.show(
                                            context,
                                            msg: 'Vui lòng nhập tên đăng nhập',
                                            textColor: redColor,
                                          );
                                        } else if (controller
                                            .passwordController
                                            .text
                                            .isEmpty) {
                                          VxToast.show(
                                            context,
                                            msg: 'Vui lòng nhập mật khẩu',
                                            textColor: redColor,
                                          );
                                        } else {
                                          FocusScope.of(
                                            context,
                                          ).requestFocus(FocusNode());
                                          controller.isLoading(true);
                                          try {
                                            await controller.loginMethod(
                                              context: context,
                                            );
                                          } catch (e) {
                                            VxToast.show(
                                              context,
                                              msg: 'Đăng nhập thất bại: $e',
                                              textColor: redColor,
                                            );
                                            debugPrint("Login error: $e");
                                          }
                                          controller.isLoading(false);
                                        }
                                      },
                                      color: green,
                                      textColor: whiteColor,
                                      title: dangnhap,
                                    ).box.width(context.screenWidth - 50).make(),
                              30.heightBox,
                              "Hoặc quét mã QR".text.color(fontGrey).make(),
                              5.heightBox,
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  CircleAvatar(
                                    backgroundColor: lightGrey,
                                    radius: 25.0,
                                    child: Image.asset(
                                      socialIconList.isNotEmpty
                                          ? socialIconList[0]
                                          : 'assets/icons/qr.png',
                                      width: 30.0,
                                    ),
                                  ).onTap(() {
                                    scanQR();
                                  }),
                                ],
                              ),
                            ],
                          ).box.white.rounded
                          .padding(const EdgeInsets.all(16.0))
                          .width(context.screenWidth - 70)
                          .shadowSm
                          .make(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

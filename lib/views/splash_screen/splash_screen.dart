// ignore_for_file: unused_field

import 'dart:async';
import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../consts/consts.dart';
import '../../controllers/camera_controller.dart';
import '../../services/api_services.dart';
import '../auth_screen/login_screen.dart';
import '../../widget_common/applogo_widget.dart';
import '../../widget_common/disconnect.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  var controller = Get.put(CameraController());

  ConnectivityResult _connectionStatus = ConnectivityResult.none;
  final Connectivity _connectivity = Connectivity();
  late StreamSubscription<List<ConnectivityResult>> _connectivitySubscription;

  @override
  void initState() {
    super.initState();
    initConnectivity();

    // Lắng nghe thay đổi kết nối (bản mới trả về List<ConnectivityResult>)
    _connectivitySubscription = _connectivity.onConnectivityChanged.listen((
      List<ConnectivityResult> results,
    ) {
      final result = results.isNotEmpty
          ? results.first
          : ConnectivityResult.none;
      _updateConnectionStatus(result);
    });

    _getDeviceId();

    Future.delayed(const Duration(seconds: 3), () {
      changeScreen();
    });
  }

  @override
  void dispose() {
    _connectivitySubscription.cancel();
    super.dispose();
  }

  // Kiểm tra kết nối lúc mở app
  Future<void> initConnectivity() async {
    try {
      List<ConnectivityResult> results = await _connectivity
          .checkConnectivity();
      ConnectivityResult result = results.isNotEmpty
          ? results.first
          : ConnectivityResult.none;

      if (!mounted) return;
      return _updateConnectionStatus(result);
    } on PlatformException catch (e) {
      debugPrint("Couldn't check connectivity status: $e");
    }
  }

  Future<void> _updateConnectionStatus(ConnectivityResult result) async {
    setState(() {
      _connectionStatus = result;
    });
  }

  // Điều hướng sau splash
  changeScreen() async {
    String token = controller.token.toString();
    String devicesId = controller.devicesId.toString();
    debugPrint('data $token');

    if (token.toString().isNotEmptyAndNotNull) {
      var data = {
        'token': token.toString(),
        'info_device': devicesId.toString(),
      };
      await ApiServices().apiCheck(req: data, context: context);
    } else {
      Get.to(() => const LoginScreen());
    }
  }

  // Lấy deviceId
  void _getDeviceId() async {
    final DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    String? deviceId;

    if (kIsWeb) {
      final webBrowserInfo = await deviceInfo.webBrowserInfo;
      deviceId =
          '${webBrowserInfo.vendor ?? '-'} + ${webBrowserInfo.userAgent ?? '-'} + ${webBrowserInfo.hardwareConcurrency.toString()}';
    } else if (Platform.isAndroid) {
      final androidId = await deviceInfo.androidInfo;
      deviceId = androidId.id;
    } else if (Platform.isIOS) {
      final iosInfo = await deviceInfo.iosInfo;
      deviceId = iosInfo.identifierForVendor;
    } else if (Platform.isLinux) {
      final linuxInfo = await deviceInfo.linuxInfo;
      deviceId = linuxInfo.machineId;
    } else if (Platform.isWindows) {
      final windowsInfo = await deviceInfo.windowsInfo;
      deviceId = windowsInfo.deviceId;
    } else if (Platform.isMacOS) {
      final macOsInfo = await deviceInfo.macOsInfo;
      deviceId = macOsInfo.systemGUID;
    }

    setState(() {
      controller.devicesId = deviceId.toString();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: white,
      body: Center(
        child: Column(
          children: [
            Align(
              alignment: Alignment.topLeft,
              child: Image.asset(icSplashBg, width: 300.0),
            ),
            _connectionStatus == ConnectivityResult.none
                ? appDisconnect()
                : appLogoWidget(),
            10.heightBox,
            _connectionStatus == ConnectivityResult.none
                ? loiketnoi.text
                      .fontFamily(semiBold)
                      .size(26.0)
                      .color(purpleColor)
                      .make()
                : tenungdung.text
                      .fontFamily(semiBold)
                      .size(26.0)
                      .color(purpleColor)
                      .make(),
            10.heightBox,
            _connectionStatus == ConnectivityResult.none
                ? kiemtra.text.color(purpleColor).make()
                : tenphienban.text.color(purpleColor).make(),
            const Spacer(),
            _connectionStatus == ConnectivityResult.none
                ? Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      OutlinedButton(
                        onPressed: () => Get.offAll(() => const SplashScreen()),
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: red),
                          backgroundColor: red,
                        ),
                        child: Row(
                          children: [
                            thulai.text
                                .fontFamily(semiBold)
                                .color(white)
                                .make(),
                          ],
                        ),
                      ),
                    ],
                  )
                : Container(),
            30.heightBox,
          ],
        ),
      ),
    );
  }
}

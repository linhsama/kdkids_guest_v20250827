// ignore_for_file: unused_field

import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'dart:io';
import '../../consts/consts.dart';
import '../../controllers/camera_controller.dart';
import '../../services/api_services.dart';
import 'login_screen.dart';
import '../splash_screen/splash_screen.dart';
import '../../widget_common/applogo_widget.dart';
import '../../widget_common/disconnect.dart';
import '../../widget_common/lock.dart';

class LockScreen extends StatefulWidget {
  const LockScreen({Key? key}) : super(key: key);

  @override
  createState() => _LockScreenState();
}

class _LockScreenState extends State<LockScreen> {
  var controller = Get.put(CameraController());
  @override
  void initState() {
    super.initState();
    initConnectivity();

    _connectivitySubscription =
        _connectivity.onConnectivityChanged.listen(
              _updateConnectionStatus
                  as void Function(List<ConnectivityResult> event)?,
            )
            as StreamSubscription<ConnectivityResult>;
  }

  ConnectivityResult _connectionStatus = ConnectivityResult.none;
  final Connectivity _connectivity = Connectivity();
  late StreamSubscription<ConnectivityResult> _connectivitySubscription;

  @override
  void dispose() {
    _connectivitySubscription.cancel();
    super.dispose();
  }

  // Platform messages are asynchronous, so we initialize in an async method.
  Future<void> initConnectivity() async {
    late ConnectivityResult result;
    // Platform messages may fail, so we use a try/catch PlatformException.
    try {
      result = (await _connectivity.checkConnectivity()) as ConnectivityResult;
    } on PlatformException catch (e) {
      print('Couldn\'t check connectivity status: ${e}');
      return;
    }

    // If the widget was removed from the tree while the asynchronous platform
    // message was in flight, we want to discard the reply rather than calling
    // setState to update our non-existent appearance.
    if (!mounted) {
      return Future.value(null);
    }

    return _updateConnectionStatus(result);
  }

  Future<void> _updateConnectionStatus(ConnectivityResult result) async {
    setState(() {
      _connectionStatus = result;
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
            _connectionStatus.toString() == 'ConnectivityResult.none'
                ? appDisconnect()
                : appLockWidget(),
            10.heightBox,
            _connectionStatus.toString() == 'ConnectivityResult.none'
                ? loiketnoi.text
                      .fontFamily(semiBold)
                      .size(26.0)
                      .color(purpleColor)
                      .make()
                : thongbao.text
                      .fontFamily(semiBold)
                      .size(26.0)
                      .color(purpleColor)
                      .make(),
            10.heightBox,
            _connectionStatus.toString() == 'ConnectivityResult.none'
                ? kiemtra.text.color(purpleColor).make()
                : danbaotri.text.color(purpleColor).make(),
            const Spacer(),
            _connectionStatus.toString() == 'ConnectivityResult.none'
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
                : Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      OutlinedButton(
                        onPressed: () {
                          if (Platform.isAndroid) {
                            SystemNavigator.pop();
                          } else if (Platform.isIOS) {
                            exit(0);
                          }
                        },
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: red),
                          backgroundColor: red,
                        ),
                        child: Row(
                          children: [
                            trolaisau.text
                                .fontFamily(semiBold)
                                .color(white)
                                .make(),
                          ],
                        ),
                      ),
                    ],
                  ),
            30.heightBox,
          ],
        ),
      ),
    );
  }
}

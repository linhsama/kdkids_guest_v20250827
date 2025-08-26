// ignore_for_file: unused_field

import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'dart:io';
import '../../consts/consts.dart';
import '../../controllers/camera_controller.dart';
import '../splash_screen/splash_screen.dart';
import '../../widget_common/disconnect.dart';

class DisconnectScreen extends StatefulWidget {
  const DisconnectScreen({Key? key}) : super(key: key);

  @override
  createState() => _DisconnectScreenState();
}

class _DisconnectScreenState extends State<DisconnectScreen> {
  var controller = Get.put(CameraController());
  @override
  void initState() {
    super.initState();
    initConnectivity();

    _connectivitySubscription =
        _connectivity.onConnectivityChanged.listen(_updateConnectionStatus as void Function(List<ConnectivityResult> event)?) as StreamSubscription<ConnectivityResult>;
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
              child: Image.asset(
                icSplashBg,
                width: 300.0,
              ),
            ),
            appDisconnect(),
            10.heightBox,
            loiketnoi.text
                .fontFamily(semiBold)
                .size(26.0)
                .color(purpleColor)
                .make(),
            10.heightBox,
            kiemtra.text.color(purpleColor).make(),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                OutlinedButton(
                  onPressed: () => Get.offAll(() => const SplashScreen()),
                  style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: red), backgroundColor: red),
                  child: Row(
                    children: [
                      thulai.text.fontFamily(semiBold).color(white).make(),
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

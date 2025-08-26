import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:kimdong_guest/widget_common/exit_dialog.dart';

import '../../consts/consts.dart';
import '../../controllers/camera_controller.dart';
import '../../controllers/home_controller.dart';
import '../camera_screen/camera_screen.dart';
import 'home_screen.dart';
import 'home_screen_single.dart';
import '../profile_screen/profile_screen.dart';
import '../splash_screen/splash_screen.dart';
import '../../widget_common/disconnect.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  var cameraController = Get.put(CameraController());
  var controller = Get.put(HomeController());
  ConnectivityResult _connectionStatus = ConnectivityResult.none;
  final Connectivity _connectivity = Connectivity();
  late StreamSubscription<List<ConnectivityResult>> _connectivitySubscription;

  var navbarItems = [
    BottomNavigationBarItem(
      icon: Image.asset(icDashboard, width: 26.0),
      label: tienich,
    ),
    BottomNavigationBarItem(
      icon: Image.asset(icCamera, width: 26.0),
      label: camera,
    ),
    BottomNavigationBarItem(
      icon: Image.asset(icUser, width: 26.0),
      label: taikhoan,
    ),
  ];

  var navBody = [
    Get.find<CameraController>().id_2.isNotEmptyAndNotNull
        ? const HomeScreen()
        : const HomeScreenSingle(),
    const CameraScreen(),
    const ProfileScreen(),
  ];

  @override
  void initState() {
    super.initState();
    initConnectivity();
    _connectivitySubscription = Connectivity().onConnectivityChanged.listen((
      List<ConnectivityResult> results,
    ) {
      setState(() {
        _connectionStatus =
            results.isNotEmpty &&
                results.any((result) => result != ConnectivityResult.none)
            ? ConnectivityResult
                  .wifi // Use wifi as a placeholder for connected state
            : ConnectivityResult.none;
      });
    });
  }

  @override
  void dispose() {
    _connectivitySubscription.cancel();
    super.dispose();
  }

  Future<void> initConnectivity() async {
    try {
      final result = await _connectivity.checkConnectivity();
      setState(() {
        _connectionStatus =
            result.isNotEmpty && result.any((r) => r != ConnectivityResult.none)
            ? ConnectivityResult
                  .wifi // Use wifi as a placeholder
            : ConnectivityResult.none;
      });
    } catch (e) {
      debugPrint("Connectivity check error: $e");
      setState(() => _connectionStatus = ConnectivityResult.none);
    }
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        showDialog(
          barrierDismissible: false,
          context: context,
          builder: (context) => exitDialog(context: context),
        );
        return false;
      },
      child: _connectionStatus == ConnectivityResult.none
          ? Scaffold(
              backgroundColor: white,
              body: Center(
                child: Column(
                  children: [
                    Align(
                      alignment: Alignment.topLeft,
                      child: Image.asset(icSplashBg, width: 300.0),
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
                          onPressed: () =>
                              Get.offAll(() => const SplashScreen()),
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
                    ),
                    30.heightBox,
                  ],
                ),
              ),
            )
          : Scaffold(
              body: Column(
                children: [
                  Obx(
                    () => Expanded(
                      child: navBody.elementAt(
                        controller.currentNavIndex.value,
                      ),
                    ),
                  ),
                ],
              ),
              bottomNavigationBar: Obx(
                () => BottomNavigationBar(
                  currentIndex: controller.currentNavIndex.value,
                  items: navbarItems,
                  backgroundColor: whiteColor,
                  type: BottomNavigationBarType.fixed,
                  selectedItemColor: blueColor,
                  selectedLabelStyle: const TextStyle(fontFamily: semiBold),
                  onTap: (value) {
                    controller.currentNavIndex.value = value;
                  },
                ),
              ),
            ),
    );
  }
}

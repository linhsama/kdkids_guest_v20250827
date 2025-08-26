import 'package:flutter/services.dart';
import 'consts/consts.dart';
import 'controllers/camera_controller.dart';
import 'services/api_services.dart';
import 'views/splash_screen/splash_screen.dart';
import 'package:media_kit/media_kit.dart';

Future main() async {
  WidgetsFlutterBinding.ensureInitialized();
  MediaKit.ensureInitialized();
  await SystemChrome.setPreferredOrientations(
    [
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ],
  );
  runApp(const Main());
}

class Main extends StatefulWidget {
  const Main({Key? key}) : super(key: key);

  @override
  createState() => _MainState();
}

class _MainState extends State<Main> with WidgetsBindingObserver {
  var controller = Get.put(CameraController());

  @override
  void initState() {
    super.initState();
       SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    
    WidgetsBinding.instance.addObserver(this);
    debugPrint("state initState");
  }

  @override
  void dispose() {
    super.dispose();
    WidgetsBinding.instance.removeObserver(this);
    debugPrint("state dispose");
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) async {
    super.didChangeAppLifecycleState(state);
    debugPrint("state $state");
    if (state == AppLifecycleState.inactive) return;
    if (state == AppLifecycleState.detached ||
        state == AppLifecycleState.paused ||
        state == AppLifecycleState.hidden) {
      var data = {
        'id_msg': controller.id_msg.toString(),
        'state_msg': state.toString()
      };
      debugPrint('state id_msg ${controller.id_msg.toString()}');
      await ApiServices().apiMsgLogout(req: data);
    }
  }

  @override
  Widget build(BuildContext context) {
    return const MyApp();
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
 

    // Using getX change MaterialApp to GetMaterialApp
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: appName,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.transparent,
        appBarTheme: const AppBarTheme(
          iconTheme: IconThemeData(
            color: darkFontGrey,
          ),
          elevation: 0.0,
          backgroundColor: Colors.transparent,
        ),
        fontFamily: regular,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}

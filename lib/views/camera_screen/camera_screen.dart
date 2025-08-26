import '../../consts/consts.dart';
import 'single_player_single_video.dart';

class CameraScreen extends StatefulWidget {
  const CameraScreen({super.key});

  @override
  createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen> {
  @override
  Widget build(BuildContext context) {
    return Material(
      child: Scaffold(
        appBar: AppBar(
            automaticallyImplyLeading: false,
            centerTitle: true,
            title: camera.text.color(purpleColor).make()),
        body: const SinglePlayerSingleVideoScreen(),
      ),
    );
  }
}

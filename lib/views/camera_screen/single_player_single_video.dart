import 'package:flutter/material.dart';
import '../../controllers/camera_controller.dart';
import 'video_data.dart';

import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';

import '../../consts/consts.dart';

class SinglePlayerSingleVideoScreen extends StatefulWidget {
  const SinglePlayerSingleVideoScreen({Key? key}) : super(key: key);

  @override
  State<SinglePlayerSingleVideoScreen> createState() =>
      _SinglePlayerSingleVideoScreenState();
}

class _SinglePlayerSingleVideoScreenState
    extends State<SinglePlayerSingleVideoScreen> with WidgetsBindingObserver {
  final configuration = ValueNotifier<VideoControllerConfiguration>(
    const VideoControllerConfiguration(enableHardwareAcceleration: true),
  );
  late final Player player = Player();
  late final VideoController controller = VideoController(
    player,
    configuration: configuration.value,
  );
  var camController = Get.put(CameraController());

  static const _height = 400.0;

  late List<VideoData> listVideos;
  late int selectedVideoIndex;
  void fillVideos() {
    listVideos = [
      VideoData(
        name: camController.tenlop_1,
        desc: camController.tendaydu_1,
        path: camController.rtsp_1,
        type: VideoType.network,
      ),
    ];
  }

  @override
  void initState() {
    super.initState();
    //
    fillVideos();
    selectedVideoIndex = 0;
    //
    final initVideo = listVideos[selectedVideoIndex];
    player.open(Media(initVideo.path.toString()));
    player.stream.error.listen((error) => debugPrint(error));

    AudioDevice device = player.state.audioDevice;
    player.stream.audioDevice.listen((event) {
      AudioDevice device = event;
    });
  }

  @override
  void dispose() {
    player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (camController.tenlop_2.isNotEmptyAndNotNull && listVideos.length < 2) {
      setState(() {
        listVideos.add(
          VideoData(
            name: camController.tenlop_2,
            desc: camController.tendaydu_2,
            path: camController.rtsp_2,
            type: VideoType.network,
          ),
        );
      });
    }

    return MaterialVideoControlsTheme(
      normal: MaterialVideoControlsThemeData(
        // controlsHoverDuration: Duration.zero,
        displaySeekBar: false,
        automaticallyImplySkipNextButton: false,
        automaticallyImplySkipPreviousButton: false,

        seekOnDoubleTap: false,
      ),
      fullscreen: MaterialVideoControlsThemeData(
        // controlsHoverDuration: Duration.zero,
        displaySeekBar: false,
        automaticallyImplySkipNextButton: false,
        automaticallyImplySkipPreviousButton: false,
        seekOnDoubleTap: false,
      ),
      child: ListView(
        children: [
          Stack(children: [
            SizedBox(
                height: _height,
                child: Video(
                  controller: controller,
                ))
          ]),
          ListView.builder(
            shrinkWrap: true,
            itemCount: listVideos.length,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (BuildContext context, int index) {
              final video = listVideos[index];

              return ListTile(
                dense: true,
                selected: selectedVideoIndex == index,
                selectedTileColor: Colors.black54,
                leading: Icon(
                  Icons.cloud,
                  color:
                      selectedVideoIndex == index ? Colors.white : Colors.black,
                ),
                title: Text(
                  video.name,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: selectedVideoIndex == index
                        ? Colors.white
                        : Colors.black,
                  ),
                ),
                subtitle: Text(
                  video.desc,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: selectedVideoIndex == index
                        ? Colors.white
                        : Colors.black,
                  ),
                ),
                onTap: () {
                  player.open(Media(video.path.toString()));
                  AudioDevice device = player.state.audioDevice;
                  player.stream.audioDevice.listen((event) {
                    AudioDevice device = event;
                  });
                  setState(() {
                    selectedVideoIndex = index;
                  });
                },
              );
            },
          ),
        ],
      ),
    );
  }
}

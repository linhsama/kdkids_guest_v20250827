class VideoData {
  final String name;
  final String desc;
  final String path;
  final VideoType type;

  VideoData({
    required this.name,
    required this.desc,
    required this.path,
    required this.type,
  });
}

enum VideoType {
  asset,
  file,
  network,
  recorded,
}

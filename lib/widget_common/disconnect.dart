import '../consts/consts.dart';

Widget appDisconnect() {
  return Image.asset(
    icDisconnect,
    fit: BoxFit.cover,
    height: 100,
  ).box.white.padding(const EdgeInsets.all(10.0)).rounded.make();
}

import '../consts/consts.dart';

Widget appLockWidget() {
  return Image.asset(
    icLockBg,
    fit: BoxFit.cover,
    height: 100,
  ).box.white.padding(const EdgeInsets.all(10.0)).rounded.make();
}

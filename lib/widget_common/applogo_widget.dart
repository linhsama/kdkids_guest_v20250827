import '../consts/consts.dart';

Widget appLogoWidget() {
  return Image.asset(
    icLogo,
    fit: BoxFit.cover,
    height: 100,
  ).box.white.padding(const EdgeInsets.all(10.0)).rounded.make();
}

import '../consts/consts.dart';

class ProfileController extends GetxController {
  var tentaikhoan = TextEditingController();
  var matkhau = TextEditingController();

  var profileImgPath = ''.obs;
  var profileImageLink = '';
  var isLoading = false.obs;
}

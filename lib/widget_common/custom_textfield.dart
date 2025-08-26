import '../consts/consts.dart';

Widget customTextField(
    {required String title,
    required String hint,
    required controller,
    required obscureText,
    required,
    isDesc = false,
    enabled = true,
    maxLength = 254,
    keyboardTypes = TextInputType.text,
    textInputAction = TextInputAction.next}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      title.text.color(darkFontGrey).fontFamily(semiBold).size(16.0).make(),
      5.heightBox,
      TextFormField(
        enabled: enabled,
        keyboardType: keyboardTypes,
        maxLength: maxLength,
        textInputAction: textInputAction,
        obscureText: obscureText,
        controller: controller,
        maxLines: isDesc ? 4 : 1,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle:
              const TextStyle(fontFamily: semiBold, color: textfieldGrey),
          isDense: true,
          fillColor: lightGrey,
          filled: true,
          border: InputBorder.none,
          focusedBorder: const OutlineInputBorder(
            borderSide: BorderSide(color: darkFontGrey),
          ),
        ),
      ),
      5.heightBox,
    ],
  );
}

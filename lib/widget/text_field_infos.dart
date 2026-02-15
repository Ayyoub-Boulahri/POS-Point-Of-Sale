import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pos/constants/app_colors.dart';

Widget textFieldInfos({
  required String label,
  TextInputType inputType = TextInputType.text,
  required String hintText,
  String? suffixText,
  IconData? icon,
  int maxLines = 1,
  required TextEditingController controller,
  Function(String?)? validator,
  bool isRequired = false,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        label + (isRequired ? ' *' : ''),
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 16.sp,
        ),
      ),
      10.verticalSpace,
      // TextFormField with proper validation
      TextFormField(
        keyboardType: inputType,
        controller: controller,
        maxLines: maxLines,
        validator:
            validator == null ? (value) => null : (value) => validator(value),
        decoration: InputDecoration(
          filled: true,
          fillColor: AppColors.textFieldBackgroundColor,
          hintText: hintText,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(10.r)),
            borderSide: BorderSide.none,
          ),
          prefixIcon: icon != null ? Icon(icon) : null,
          suffixText: suffixText,
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.r),
            borderSide: const BorderSide(color: Colors.red),
          ),
        ),
      ),
    ],
  );
}

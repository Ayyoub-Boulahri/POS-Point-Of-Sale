import 'package:flutter/material.dart';
import 'package:pos/constants/app_colors.dart';

class NextButton extends StatelessWidget {
  void Function()? onPressed = () {};
  NextButton({this.onPressed, super.key});
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.secondaryColor,
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "Next",
            style: TextStyle(color: Colors.white),
          ),
          Icon(
            Icons.arrow_forward,
            color: Colors.white,
          ),
        ],
      ),
    );
  }
}

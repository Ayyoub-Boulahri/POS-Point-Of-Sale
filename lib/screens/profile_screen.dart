import 'package:flutter/material.dart';
import 'package:pos/constants/app_colors.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  //final AuthController authController = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
      return Scaffold(
        appBar: AppBar(
          title: const Text("Profile"),
        ),
        body: Center(
          child: Column(
            children: [
              // the profile Avatar
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: const Color(0xff7c94b6),
                  image: const DecorationImage(
                    image: NetworkImage(
                        "https://ui-avatars.com/api/?name=ayyoub+boulahri&font-size=0.36&color=233467&background=DBE1FF"),
                    fit: BoxFit.cover,
                  ),
                  borderRadius: const BorderRadius.all(Radius.circular(50.0)),
                  border: Border.all(
                    color: AppColors.primaryColor,
                    width: 4.0,
                  ),

                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.4),
                      spreadRadius: 2,
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10,),
              const Text(
                "Ayyoub Boulahri",
                style: TextStyle(
                  fontSize: 30,
                  fontFamily: 'Roboto',
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryColor,
                ),
              ),
              const Text(
                "ayyoubboulahri@gmail.com",
                style: TextStyle(
                  fontFamily: 'Roboto',
                  color: AppColors.textLightColor,
                ),
              ),
              const Divider(
                endIndent: 20,
                indent: 20,
              ),
            ],
          ),
        ),
      );
  }
}

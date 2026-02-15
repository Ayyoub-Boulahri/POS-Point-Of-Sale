import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../constants/app_colors.dart';
import '../controllers/auth_controller.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final AuthController authController = Get.put(AuthController());
    final formKey = authController.formKeyAuth;
    return Scaffold(
      backgroundColor: AppColors.secondaryColor.withOpacity(0.8),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Form(
              key: formKey,
              child: Column(
                children: [
                  SizedBox(height: 125.h),
                  Image.asset(
                      "assets/medyouin_logo/medyouin-logo-768x168.png"), //logo
                  SizedBox(height: 115.h),
                  SizedBox(
                    height: authController.commonHeight,
                    width: authController.commonWidth,
                    child: TextFormField(
                      //for email
                      controller: authController.emailController,
                      decoration: InputDecoration(
                        errorStyle: const TextStyle(
                          height:
                              0.1, // Reduces the space that the error text occupies
                        ),
                        fillColor: Colors.white.withOpacity(0.9),
                        filled: true,
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(25.r),
                            borderSide: BorderSide.none),
                        hintText: "Email",
                        prefixIcon: const Icon(Icons.email_outlined,
                            color: AppColors.secondaryColor),
                      ),
                      keyboardType: TextInputType.emailAddress,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your email';
                        }
                        String pattern =
                            r'^[a-zA-Z0-9._-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,4}$';
                        if (!RegExp(pattern).hasMatch(value)) {
                          return 'Please enter a valid email';
                        }
                        return null;
                      },
                    ),
                  ),
                  SizedBox(height: 15.h),
                  SizedBox(
                    width: authController.commonWidth,
                    height: authController.commonHeight,
                    child: Obx(() => TextFormField(
                          //for password
                          controller: authController.passwordController,
                          obscureText: authController.passwordVisible.value,
                          decoration: InputDecoration(
                            errorStyle: const TextStyle(
                              height:
                                  0.1, // Reduces the space that the error text occupies
                            ),
                            fillColor: Colors.white.withOpacity(0.9),
                            filled: true,
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(25.r),
                                borderSide: BorderSide.none),
                            hintText: "Password",
                            prefixIcon: const Icon(Icons.lock_outline,
                                color: AppColors.secondaryColor),
                            suffixIcon: IconButton(
                              onPressed:
                                  authController.togglePasswordVisibility,
                              icon: Icon(
                                  authController.passwordVisible.value
                                      ? Icons.visibility_off
                                      : Icons.visibility,
                                  color: AppColors.secondaryColor),
                            ),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your password';
                            }
                            return null;
                          },
                        )),
                  ),
                  SizedBox(height: 55.h),
                  SizedBox(
                    height: authController.commonHeight,
                    width: authController.commonWidth,
                    child: ElevatedButton(
                      onPressed: () {
                        if (formKey.currentState!.validate()) {
                          authController.login(
                              authController.emailController.text,
                              authController.passwordController.text
                          );
                          //authController.formKey.currentState!.reset();
                          authController.passwordController.clear();
                          authController.emailController.clear();
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        // backgroundColor: AppColors.secondaryColor,
                        backgroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25.r)),
                        minimumSize: Size(340.w, 45.h),
                        elevation: 5,
                      ),
                      child: Text(
                        'Sign In',
                        style: TextStyle(
                            fontSize: 18.sp,
                            // color: AppColors.primaryColor
                            color: Colors.white
                            //color: Colors.white
                            ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

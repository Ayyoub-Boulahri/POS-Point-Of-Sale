import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pos/routes/routes_names.dart';
import 'package:pos/widget/app_drawer.dart';

import '../constants/app_colors.dart';
import '../controllers/home_controller.dart';
import '../controllers/widget_controller/app_drawer_controller.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  final drawerController = Get.find<AppDrawerController>();

  final HomeController homeController = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return Obx(
            () => PopScope(
                canPop: homeController.canPop.value,
                onPopInvoked: (bool value) {
                  homeController.handleBackPress();
                },
        child: Scaffold(
          key: _scaffoldKey,
          backgroundColor: Colors.white,
          appBar: AppBar(
            title: Text('Accueil', style: TextStyle(fontSize: 22.sp)),
            backgroundColor: Colors.white,
            actions: [
              IconButton(
                icon: Icon(Icons.person, size: 24.sp),
                onPressed: () {
                  Get.toNamed(RoutesNames.profile);
                },
              ),
            ],
          ),
          body: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                SizedBox(height: 160.h),
                Image.asset('assets/medyouin_logo/medyouin_logo.png'),
                SizedBox(height: 160.h),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Text(
                    'Votre POS de confiance pour un avenir durable.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      //color: AppColors.secondaryColor,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                SizedBox(height: 30.h),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor: AppColors.secondaryColor,
                    padding: EdgeInsets.symmetric(horizontal: 50.w, vertical: 10.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                  ),
                  onPressed: () {
                    _scaffoldKey.currentState?.openDrawer();
                  },
                  child: Text('Commencer', style: TextStyle(fontSize: 16.sp)),
                ),
              ],
            ),
          ),
          drawer: const AppDrawer(),
        )
    )
    );
  }
}

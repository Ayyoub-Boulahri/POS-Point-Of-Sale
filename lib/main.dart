import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pos/constants/app_colors.dart';
import 'package:pos/routes/routes.dart';
import 'package:pos/routes/routes_names.dart';
import 'controllers/auth_controller.dart';
import 'controllers/widget_controller/app_drawer_controller.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  //SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  //Get.put(AuthController());
  //Get.lazyPut(() => AuthController());

  // Get temporary directory

  Get.put(AppDrawerController());
  runApp(
    ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      splitScreenMode: false,
      builder: (context, child) {
        return GetMaterialApp(
          initialBinding: BindingsBuilder(() {
            Get.put(AuthController());
          }),

          debugShowCheckedModeBanner: false,
          title: 'Antoum Radio',
          theme: ThemeData(
            useMaterial3: true,
            // fontFamily: 'antona',
            primaryColor: AppColors.primaryColor,
          ),
          //home: const SplashScreen(),
          initialRoute: RoutesNames.splash,
          getPages: Routes.routes,
        );
      },
    ),
  );
}

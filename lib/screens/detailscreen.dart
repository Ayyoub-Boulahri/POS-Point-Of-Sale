import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:pos/constants/app_colors.dart';
import 'package:pos/controllers/article_en_kit_controllers/article_en_kit_controllers.dart';
import 'package:pos/model/article_en_kit.dart';
import 'package:pos/screens/articles/article_details_screen.dart';
import 'package:pos/widget/article_card.dart';

class ArticleEnKitDetailsScreen extends StatelessWidget {
  ArticleEnKit articleEnKit;
  ArticleEnKitDetailsScreen({super.key, required this.articleEnKit});

  @override
  Widget build(BuildContext context) {
    ArticleEnKitControllers articleEnKitControllers =
        Get.find<ArticleEnKitControllers>();
    return Scaffold(
      extendBodyBehindAppBar: false,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text("Article Details"),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                SizedBox(
                  height: 280,
                  width: double.infinity,
                  child: Image.asset(
                    'assets/camera.jpg',
                    fit: BoxFit.cover,
                  ),
                ),
                Container(
                    height: 280,
                    alignment: Alignment.bottomLeft,
                    padding: const EdgeInsets.symmetric(
                      vertical: 10,
                      horizontal: 10,
                    ),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withOpacity(0),
                          Colors.black.withOpacity(0.6),
                        ],
                        stops: const [0.2, 1],
                      ),
                    ),
                    child: Row(
                      children: [
                        SvgPicture.asset(
                          "assets/icons/barcode.svg",
                          color: Colors.white,
                          width: 16.w,
                        ),
                        6.horizontalSpace,
                        Text(
                          articleEnKit.itemKitNumber.toString(),
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    )),
              ],
            ),
            10.verticalSpace,
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    articleEnKit.name,
                    style: TextStyle(
                      fontSize: 24.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        vertical: 10, horizontal: 16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.5),
                          spreadRadius: 2,
                          blurRadius: 6,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        infoPart(
                            'prix Gros : ',
                            '${articleEnKitControllers.getPackPrixGros(articleEnKit)} Dhs',
                            AppColors.primaryColor),
                        infoPart(
                            'Prix Detail : ',
                            '${articleEnKitControllers.getPackPrixDetails(articleEnKit)} Dhs',
                            AppColors.primaryColor),
                        infoPart(
                            'Quantity : ',
                            articleEnKitControllers
                                .getMinimumQuantity(articleEnKit)
                                .toString(),
                            AppColors.secondaryColor),
                      ],
                    ),
                  ),
                  26.verticalSpace,
                  Container(
                    padding: const EdgeInsets.symmetric(
                        vertical: 10, horizontal: 16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.5),
                          spreadRadius: 2,
                          blurRadius: 6,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Description",
                          style: TextStyle(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        6.verticalSpace,
                        Text(
                          articleEnKit.description.toString(),
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.normal,
                            color: const Color.fromARGB(255, 46, 46, 46),
                          ),
                        ),
                      ],
                    ),
                  ),
                  14.verticalSpace,
                  Text(
                    "Article list : ",
                    style:
                        TextStyle(fontWeight: FontWeight.bold, fontSize: 20.sp),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 500.h,
              child: ListView.builder(
                padding: EdgeInsets.zero,
                itemCount: articleEnKit.articleList!.length,
                itemBuilder: (context, index) {
                  final article = articleEnKit.articleList![index];
                  return Padding(
                    padding:
                        const EdgeInsets.symmetric(vertical: 4, horizontal: 10),
                    child: ArticleCard(article: article),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

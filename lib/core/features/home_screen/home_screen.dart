import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:news_app/core/features/home_screen/widget/artical_card_widget.dart';
import 'package:news_app/core/features/home_screen/widget/custom_category_item_widget.dart';
import 'package:news_app/core/features/home_screen/widget/top_headline_item_widget.dart';
import 'package:news_app/core/styles/app_test_styles.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xffE9EEFA),
        toolbarHeight: 120.h,
        title: Text("explore".tr(), style: AppTextStyles.black14SemiBold),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.search, color: Color(0xff231F20)),
          ),
        ],
      ),
      body: Column(
        children: [
          Gap(16),
          Padding(
            padding: EdgeInsetsDirectional.only(start: 32.w),
            child: SizedBox(
              height: 60.h,
              child: ListView(
                scrollDirection: Axis.horizontal,
                physics: BouncingScrollPhysics(),
                children: [
                  CustomCategoryItemWidget(title: "travel".tr()),
                  CustomCategoryItemWidget(title: "technology".tr()),
                  CustomCategoryItemWidget(title: "business".tr()),
                  CustomCategoryItemWidget(title: "entertainment".tr()),
                ],
              ),
            ),
          ),
          Gap(25),
          Padding(
            padding: EdgeInsetsGeometry.symmetric(horizontal: 32.w),
            child: Column(
              children: [
                TopHeadlineItemWidget(
                  title: "iphone",
                  authorName: "abdelrahman",
                  date: "1-7-2020",
                  imageUrl:
                      "https://imgs.search.brave.com/ft0qaP1trGBfSPgaJjmAC1NJVG66Yk1Z2nNZjEpPOIw/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly9tZWRp/YS5pc3RvY2twaG90/by5jb20vaWQvMjE3/MzU2MzA2MC9waG90/by9hcHBsZS1pcGhv/bmUtMTYtcHJvLXNt/YXJ0cGhvbmUuanBn/P3M9NjEyeDYxMiZ3/PTAmaz0yMCZjPU1f/UkQ3LVdDMFlhVGpV/N0pwYXMtMnUwc0FH/MXl0aVREY08wSTdF/RTBoZ1U9",
                ),
              ],
            ),
          ),
          Gap(15),
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 32.w),
              child: ListView(
                children: [
                  ArticleCardWidget(
                    title: "News title",
                    authorName: "Abdelrahman",
                    date: "23-july-2026",
                  ),
                  Gap(5),
                  ArticleCardWidget(
                    title: "News title",
                    authorName: "Abdelrahman",
                    date: "23-july-2026",
                  ),
                  Gap(5),
                  ArticleCardWidget(
                    title: "News title",
                    authorName: "Abdelrahman",
                    date: "23-july-2026",
                  ),
                  Gap(5),
                  ArticleCardWidget(
                    title: "News title",
                    authorName: "Abdelrahman",
                    date: "23-july-2026",
                  ),
                  Gap(5),
                  ArticleCardWidget(
                    title: "News title",
                    authorName: "Abdelrahman",
                    date: "23-july-2026",
                  ),
                  Gap(5),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

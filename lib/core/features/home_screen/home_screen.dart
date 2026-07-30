import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:news_app/core/constants/constants.dart';
import 'package:news_app/core/features/home_screen/widget/artical_card_widget.dart';
import 'package:news_app/core/features/home_screen/widget/custom_category_item_widget.dart';
import 'package:news_app/core/features/home_screen/widget/custom_textfield_search.dart';
import 'package:news_app/core/features/home_screen/widget/top_headline_item_widget.dart';
import 'package:news_app/core/features/model/top_healines_model.dart';
import 'package:news_app/core/features/services/home_screen_services.dart';
import 'package:news_app/core/networking/api_endpoints.dart';
import 'package:news_app/core/networking/api_helper.dart';
import 'package:news_app/core/routing/app_routes.dart';
import 'package:news_app/core/styles/app_test_styles.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xffE9EEFA),
        toolbarHeight: 120.h,
        title: Text("explore".tr(), style: AppTextStyles.black14SemiBold),
        actions: [
          CustomTextfieldSearch(),
          IconButton(
            onPressed: () async {
              if (context.locale.languageCode == "en") {
                await context.setLocale(const Locale("ar"));
                AppConstants.lang = "ar";
              } else {
                await context.setLocale(const Locale("en"));
                AppConstants.lang = "en";
              }
            },
            icon: const Icon(Icons.language, color: Colors.black),
          ),
        ],
      ),
      body: FutureBuilder(
        future: HomeScreenServices().getTopHeadlineArticle(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: CircularProgressIndicator(color: Colors.black),
            );
          }
          if (snapshot.hasError) {
            return Center(child: Text(snapshot.error.toString()));
          }
          if (snapshot.hasData) {
            ArticlesModel topHeadLinesModel = snapshot.data as ArticlesModel;
            if (topHeadLinesModel.totalResults == 0) {
              return Center(child: Text("no results".tr()));
            }
            return Column(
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
                        CustomCategoryItemWidget(
                          title: "travel".tr(),
                          onTap: () {
                            GoRouter.of(context).push(
                              AppRoutes.searchResultScreen,
                              extra: "travel".tr(),
                            );
                          },
                        ),
                        CustomCategoryItemWidget(
                          title: "technology".tr(),
                          onTap: () {
                            GoRouter.of(context).push(
                              AppRoutes.searchResultScreen,
                              extra: "technology".tr(),
                            );
                          },
                        ),
                        CustomCategoryItemWidget(
                          title: "business".tr(),
                          onTap: () {
                            GoRouter.of(context).push(
                              AppRoutes.searchResultScreen,
                              extra: "business".tr(),
                            );
                          },
                        ),
                        CustomCategoryItemWidget(
                          title: "entertainment".tr(),
                          onTap: () {
                            GoRouter.of(context).push(
                              AppRoutes.searchResultScreen,
                              extra: "entertainment".tr(),
                            );
                          },
                        ),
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
                        imageUrl: topHeadLinesModel.articles![0].urlToImage,

                        title: topHeadLinesModel.articles![0].title ?? "",
                        authorName: topHeadLinesModel.articles![0].author ?? "",
                        date: DateFormat.yMMMMd().format(
                          topHeadLinesModel.articles![0].publishedAt ??
                              DateTime.now(),
                        ),
                      ),
                    ],
                  ),
                ),
                Gap(15),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 32.w),
                    child: ListView.builder(
                      itemCount: topHeadLinesModel.articles!.length,
                      itemBuilder: (context, index) {
                        Article article = topHeadLinesModel.articles![index];
                        return ArticleCardWidget(article: article);
                      },
                    ),
                  ),
                ),
              ],
            );
          }
          return Center(child: Text("something went wrong"));
        },
      ),
    );
  }
}

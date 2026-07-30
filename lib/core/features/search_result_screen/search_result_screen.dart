import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:news_app/core/constants/constants.dart';
import 'package:news_app/core/features/home_screen/widget/artical_card_widget.dart';
import 'package:news_app/core/features/home_screen/widget/custom_category_item_widget.dart';
import 'package:news_app/core/features/home_screen/widget/top_headline_item_widget.dart';
import 'package:news_app/core/features/model/top_healines_model.dart';
import 'package:news_app/core/features/search_result_screen/services/search_result_services.dart';
import 'package:news_app/core/features/services/home_screen_services.dart';
import 'package:news_app/core/routing/app_routes.dart';
import 'package:news_app/core/styles/app_test_styles.dart';

class SearchResultScreen extends StatelessWidget {
  final String query;

  const SearchResultScreen({super.key, required this.query});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        actions: [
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
        backgroundColor: Colors.white,
        title: Text("search_result".tr(), style: AppTextStyles.black14SemiBold),
        centerTitle: true,
      ),
      body: FutureBuilder(
        future: SearchResultServices().searchItemByName(query),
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

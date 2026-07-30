import 'dart:developer';

import 'package:news_app/core/constants/constants.dart';
import 'package:news_app/core/features/model/top_healines_model.dart';
import 'package:news_app/core/networking/api_endpoints.dart';
import 'package:news_app/core/networking/api_helper.dart';

class HomeScreenServices {
  getTopHeadlineArticle() async {
    try {
      final response = await DioHelper.getRequest(
        endPoint: ApiEndpoints.topHealinesEndpoint,
        query: {"apikey": AppConstants.newsApiKey, "country": "us"},
      );
      if (response.statusCode == 200) {
        ArticlesModel topHeadLinesModel = ArticlesModel.fromJson(response.data);
        log(topHeadLinesModel.totalResults.toString());
        return topHeadLinesModel;
      }
    } catch (e) {
      log(e.toString());
      return Future.error(e.toString());
    }
  }
}

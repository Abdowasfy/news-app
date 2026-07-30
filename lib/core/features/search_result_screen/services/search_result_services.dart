import 'dart:developer';

import 'package:news_app/core/constants/constants.dart';
import 'package:news_app/core/features/model/top_healines_model.dart';
import 'package:news_app/core/networking/api_endpoints.dart';
import 'package:news_app/core/networking/api_helper.dart';

class SearchResultServices {
  searchItemByName(String query) async {
    try {
      final response = await DioHelper.getRequest(
        endPoint: ApiEndpoints.searchEndpoints,
        query: {
          "apikey": AppConstants.newsApiKey,
          "q": query,
          "language": AppConstants.lang,
        },
      );
      if (response.statusCode == 200) {
        ArticlesModel articlesModel = ArticlesModel.fromJson(response.data);
        log(articlesModel.totalResults.toString());
        return articlesModel;
      }
    } catch (e) {
      log(e.toString());
      return Future.error(e.toString());
    }
  }
}

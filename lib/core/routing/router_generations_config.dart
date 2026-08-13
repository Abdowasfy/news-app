import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:news_app/core/features/home_screen/article_details_screen.dart';
import 'package:news_app/core/features/home_screen/cubit/home_cubit.dart';
import 'package:news_app/core/features/home_screen/home_screen.dart';
import 'package:news_app/core/features/model/top_healines_model.dart';
import 'package:news_app/core/features/search_result_screen/search_result_screen.dart';
import 'package:news_app/core/routing/app_routes.dart';

class RouterGenerationsConfig {
  static GoRouter goRouter = GoRouter(
    initialLocation: AppRoutes.homeScreen,
    routes: [
      GoRoute(
        path: AppRoutes.homeScreen,
        name: AppRoutes.homeScreen,
        builder: (context, state) => BlocProvider(
          create: (context) => HomeCubit(),
          child: HomeScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.searchScreen,
        name: AppRoutes.searchScreen,
        builder: (context, state) => Container(),
      ),
      GoRoute(
        path: AppRoutes.searchResultScreen,
        name: AppRoutes.searchResultScreen,
        builder: (context, state) {
          final query = state.extra as String;
          return SearchResultScreen(query: query);
        },
      ),
      GoRoute(
        path: AppRoutes.articleDetailsScreen,
        name: AppRoutes.articleDetailsScreen,
        builder: (context, state) {
          final article = state.extra as Article;
          return ArticleDetailsScreen(article: article);
        },
      ),
    ],
  );
}

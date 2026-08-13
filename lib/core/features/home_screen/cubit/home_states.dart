import 'package:news_app/core/features/model/top_healines_model.dart';

abstract class HomeStates  {}


class HomeInitialState extends HomeStates {}

class LoadingTopHeadlinesState extends HomeStates {}

class SuccessTopHeadlinesState extends HomeStates {
  final ArticlesModel topHeadlines;

  SuccessTopHeadlinesState( {required this.topHeadlines});
}

class ErrorTopHeadlinesState extends HomeStates {
  final String error;

  ErrorTopHeadlinesState({required this.error});
}

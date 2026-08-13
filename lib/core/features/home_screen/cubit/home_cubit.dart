import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/features/home_screen/cubit/home_states.dart';
import 'package:news_app/core/features/repo/home_repo.dart';

class HomeCubit extends Cubit<HomeStates> {
  HomeCubit() : super(HomeInitialState());
  final HomeRepo homeRepo = HomeRepo();

  Future<void> getTopHeadlines() async {
    emit(LoadingTopHeadlinesState());
    try {
      final topHeadlines = await homeRepo.getTopHeadlineArticle();
      emit(SuccessTopHeadlinesState(topHeadlines: topHeadlines));
    } catch (e) {
      emit(ErrorTopHeadlinesState(error: e.toString()));
    }
  }
}

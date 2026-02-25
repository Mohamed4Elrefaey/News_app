import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/UI/articels/search_article_state.dart';
import 'package:news_app/models/articles_response/Article.dart';

import '../../core/remote/network/api/ApiManager.dart';

class SearchArticleViewModel extends Cubit<SearchArticleState> {
  SearchArticleViewModel() : super(InitialState());
  List<Article>? searchArticleList;
  Future<void> getSearchArticles(String keyword) async {
    if (keyword.trim().isEmpty) {
      emit(InitialState());
      return;
    }
    emit(LoadingState());
    try {
      var response = await ApiManager.getSearchArticles(keyword);
      if (response.status != 'error') {
        // success state
        final List<Article> articles = response.articles ?? [];
        if (articles.isEmpty) {
          emit(EmptyState());
        } else {
          searchArticleList = articles ;
          emit(SuccessState(filterList: articles));
        }
      } else {
        // error state
        emit(ErrorState(errorMessage: response.massage!));
      }
    } catch (e) {
      // exception error
      emit(ErrorState(errorMessage: "No Internet Connection"));
    }
  }

  void clearSearchArticles(){
    searchArticleList = null ;
  }

}

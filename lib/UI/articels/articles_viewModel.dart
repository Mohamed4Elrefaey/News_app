import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/UI/articels/articles_state.dart';
import 'package:news_app/core/remote/network/api/ApiManager.dart';
import 'package:news_app/models/articles_response/Article.dart';
import 'package:news_app/models/articles_response/Articles_response.dart';

class ArticlesViewModel extends Cubit<ArticlesState> {
  ArticlesViewModel() :super(LoadingState());

  Future<void> getArticlesList(String sourceId) async {
    try {
      emit(LoadingState());
      var response = await ApiManager.getArticles(sourceId);
      if (response.status != 'error') {
        // success state
        emit(SuccessState(articleList: response.articles??[]));
      }else{
        // error state
        emit(ErrorState(errorMessage: response.massage!));
      }
    } catch (e) {
      // exception error
      emit(ErrorState(errorMessage: "No Internet Connection"));
    }
  }
}

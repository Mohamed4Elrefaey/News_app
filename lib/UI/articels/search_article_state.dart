

import 'package:news_app/models/articles_response/Article.dart';

sealed class SearchArticleState {}
class InitialState extends SearchArticleState{}
class LoadingState extends SearchArticleState{}
class SuccessState extends SearchArticleState{
  List<Article> filterList ;
  SuccessState( {required this.filterList});
}
class ErrorState extends SearchArticleState{
  String errorMessage;
  ErrorState({required this.errorMessage});
}
class EmptyState extends SearchArticleState{}

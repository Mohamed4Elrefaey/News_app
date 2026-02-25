
import 'package:news_app/models/articles_response/Article.dart';

sealed class ArticlesState {}

class LoadingState extends ArticlesState {}
class ErrorState extends ArticlesState {
  String errorMessage ;
  ErrorState({required this.errorMessage});
}
class SuccessState extends ArticlesState{
  List<Article> articleList ;
  SuccessState({required this.articleList});
}

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/models/articles_response/Article.dart';

class ArticleCubit extends Cubit<Article?> {
  ArticleCubit():super(null);

  void setArticle(Article article){
    emit(article);
  }

  void clearArticle(){
    emit(null);
  }


}
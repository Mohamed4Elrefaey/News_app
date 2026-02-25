
import 'package:news_app/models/articles_response/Source.dart';

sealed class SourcesState {}
class LoadingState extends SourcesState{}
class ErrorState extends SourcesState{
  String errorMessage ;
  ErrorState({required this.errorMessage});
}
class SuccessState extends SourcesState{
  List<Source> sourcesList ;
  SuccessState({required this.sourcesList });
}
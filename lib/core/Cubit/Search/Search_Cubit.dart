
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/Cubit/Search/search_state.dart';

class SearchCubit extends Cubit<SearchState> {
  SearchCubit() : super(NormalState());

  void openSearch() {
    emit(SearchingState(''));
  }

  void closeSearch() {
    emit(NormalState());
  }

  void setSearchText(String text) {
    emit(SearchingState(text)); // ✅ emit هو الأساس
  }
}
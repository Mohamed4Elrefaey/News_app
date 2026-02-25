sealed class SearchState {}

class NormalState extends SearchState {}

class SearchingState extends SearchState {
  final String searchText;
  SearchingState(this.searchText);
}
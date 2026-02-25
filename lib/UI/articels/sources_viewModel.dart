import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/UI/articels/sources_state.dart';
import 'package:news_app/core/remote/network/api/ApiManager.dart';
import 'package:news_app/models/articles_response/Source.dart';
import 'package:news_app/models/source_response/Source_response.dart';

class SourcesViewModel extends Cubit<SourcesState> {
  SourcesViewModel():super(LoadingState());
  Future<void> getSources(String categoryId ) async{
    try{
      emit(LoadingState());
      var response = await ApiManager.getSources(categoryId);
      if(response.status!= 'error'){
        // success state
        emit(SuccessState(sourcesList: response.sources??[]));
      }else{
        // error state
        emit(ErrorState(errorMessage: response.massage.toString()));
      }
    }catch(e){
      // exception state
      emit(ErrorState(errorMessage: "No connection error"));
    }
  }
}

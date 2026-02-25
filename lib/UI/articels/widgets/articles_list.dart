import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_app/UI/articels/articles_state.dart';
import 'package:news_app/UI/articels/articles_viewModel.dart';
import 'package:news_app/UI/articels/search_article_viewModel.dart';
import 'package:news_app/core/Cubit/Search/Search_Cubit.dart';
import 'package:news_app/core/Cubit/Search/search_state.dart';

import '../../../models/articles_response/Article.dart';
import 'Search_Articles_List.dart';
import 'article_item.dart';

class ArticlesList extends StatelessWidget {
  String sourceId;

  ArticlesList({super.key, required this.sourceId});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => ArticlesViewModel()..getArticlesList(sourceId),
        ),
        BlocProvider(create: (context) => SearchArticleViewModel()),
      ],
      child: BlocListener<SearchCubit, SearchState>(
        listener: (context, state) {
          if (state is SearchingState) {
            context.read<SearchArticleViewModel>().getSearchArticles(
              state.searchText,
            );
          }
        },
        child: BlocBuilder<SearchCubit, SearchState>(
          builder: (context, state) {
            if (state is SearchingState) {
              return SearchArticlesList();
            } else {
              return BlocBuilder<ArticlesViewModel, ArticlesState>(
                builder: (context, state) {
                  switch (state) {
                    case LoadingState():
                      return Center(
                        child: CircularProgressIndicator(
                          color: Theme.of(context).colorScheme.onPrimary,
                        ),
                      );
                    case ErrorState():
                      return Center(
                        child: SizedBox(
                          width: double.infinity,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                state.errorMessage,
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                              SizedBox(height: 8.h),
                              ElevatedButton(
                                onPressed: () {
                                  // handle button
                                },
                                child: Text(
                                  "Try again",
                                  style: Theme.of(
                                    context,
                                  ).textTheme.titleMedium,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    case SuccessState():
                      List<Article> articles = state.articleList;
                      return Padding(
                        padding: REdgeInsets.all(12),
                        child: ListView.separated(
                          itemBuilder: (context, index) =>
                              ArticleItem(article: articles[index]),
                          separatorBuilder: (context, index) =>
                              SizedBox(height: 16.h),
                          itemCount: articles.length,
                        ),
                      );
                  }
                },
              );
            }
          },
        ),
      ),
    );
  }
}

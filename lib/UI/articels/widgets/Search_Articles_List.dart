import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_app/UI/articels/search_article_state.dart';
import 'package:news_app/UI/articels/search_article_viewModel.dart';

import '../../../models/articles_response/Article.dart';
import 'article_item.dart';

class SearchArticlesList extends StatelessWidget {
  const SearchArticlesList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SearchArticleViewModel, SearchArticleState>(
      builder: (context, state) {
        switch (state) {
          case InitialState():
            return Container();
          case LoadingState():
            return Center(
              child: CircularProgressIndicator(
                color: Theme.of(context).colorScheme.onPrimary,
              ),
            );
          case SuccessState():
            List<Article> articles = state.filterList;
            return Padding(
              padding: REdgeInsets.all(12),
              child: ListView.separated(
                itemBuilder: (context, index) =>
                    ArticleItem(article: articles[index]),
                separatorBuilder: (context, index) => SizedBox(height: 16.h),
                itemCount: articles.length,
              ),
            );
          case ErrorState():
            return Container();
          case EmptyState():
            return Container();
        }
      },
    );
  }
}

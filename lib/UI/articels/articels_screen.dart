import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_app/UI/articels/sources_state.dart';
import 'package:news_app/UI/articels/sources_viewModel.dart';
import 'package:news_app/UI/articels/widgets/articles_list.dart';
import 'package:news_app/core/Cubit/Search/Search_Cubit.dart';
import 'package:news_app/core/Cubit/Search/search_state.dart';
import 'package:news_app/models/category.dart';

import '../../models/articles_response/Source.dart';

class ArticlesScreen extends StatefulWidget {
  CategoryModel category;

  ArticlesScreen({super.key, required this.category});

  @override
  State<ArticlesScreen> createState() => _ArticlesScreenState();
}

class _ArticlesScreenState extends State<ArticlesScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SourcesViewModel()..getSources(widget.category.id),
      child: BlocBuilder<SearchCubit, SearchState>(
        builder: (context, state) {
          bool isSearch = state is SearchingState;
          return BlocBuilder<SourcesViewModel, SourcesState>(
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
                    child: Container(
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
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                case SuccessState():
                  List<Source> sources = state.sourcesList;
                  return DefaultTabController(
                    length: sources.length,
                    child: Column(
                      children: [
                        if (!isSearch)
                          TabBar(
                            isScrollable: true,
                            tabAlignment: TabAlignment.start,
                            tabs: sources
                                .map((source) => Tab(text: source.name))
                                .toList(),
                          ),
                        Expanded(
                          child: TabBarView(
                            children: sources
                                .map(
                                  (source) =>
                                      ArticlesList(sourceId: source.id ?? ""),
                                )
                                .toList(),
                          ),
                        ),
                      ],
                    ),
                  );
              }
            },
          );
        },
      ),
    ) ;
  }
}

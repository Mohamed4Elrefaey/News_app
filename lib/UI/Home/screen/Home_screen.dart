import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:news_app/UI/Home/screen/category_screen.dart';
import 'package:news_app/UI/Home/widgets/Search_app_bar.dart';
import 'package:news_app/UI/Home/widgets/home_drawer.dart';
import 'package:news_app/UI/articels/articels_screen.dart';
import 'package:news_app/core/Cubit/Search/Search_Cubit.dart';
import 'package:news_app/core/Cubit/Search/search_state.dart';
import 'package:news_app/core/provider/category_provider.dart';
import 'package:news_app/core/resources/AssetsManager.dart';
import 'package:news_app/core/resources/StringsManager.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late TextEditingController controller;
  String searchText = "";

  @override
  void initState() {
    // TODO: implement initState
    controller = TextEditingController();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    CategoryProvider provider = context.watch<CategoryProvider>();
    return BlocBuilder<SearchCubit, SearchState>(
      builder: (context, state) {
        bool isSearch = state is SearchingState;
        return Scaffold(
          appBar: isSearch
              ? SearchAppBar()
              : AppBar(
                  title: Text(
                    provider.selectedCategory != null
                        ? provider.selectedCategory!.title
                        : StringsManager.home.tr(),
                  ),
                  actions: isSearch
                      ? null
                      : [
                          InkWell(
                            onTap: () {
                              context.read<SearchCubit>().openSearch();
                            },
                            child: Padding(
                              padding: REdgeInsetsDirectional.only(end: 16),
                              child: SvgPicture.asset(
                                AssetsManager.search,
                                colorFilter: ColorFilter.mode(
                                  Theme.of(context).colorScheme.onPrimary,
                                  BlendMode.srcIn,
                                ),
                              ),
                            ),
                          ),
                        ],
                ),
          drawer: isSearch ? null : HomeDrawer(),
          body: provider.selectedCategory != null
              ? ArticlesScreen(category: provider.selectedCategory!)
              : CategoryScreen(),
        );
      },
    );
  }
}

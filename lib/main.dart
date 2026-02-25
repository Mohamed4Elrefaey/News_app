import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive_ce/hive.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';
import 'package:news_app/UI/Home/screen/Home_screen.dart';
import 'package:news_app/UI/articels/article_web.dart';
import 'package:news_app/UI/articels/search_article_viewModel.dart';
import 'package:news_app/core/Cubit/Search/Search_Cubit.dart';
import 'package:news_app/core/Cubit/language/Language_Cubit.dart';
import 'package:news_app/core/Cubit/language/languageState.dart';
import 'package:news_app/core/Cubit/view_article_cubit.dart';
import 'package:news_app/core/provider/Theme_provider.dart';
import 'package:news_app/core/provider/category_provider.dart';
import 'package:news_app/core/remote/network/api/ApiManager.dart';
import 'package:news_app/core/resources/AppTheme.dart';
import 'package:news_app/core/resources/RoutesManager.dart';
import 'package:news_app/hive_registrar.g.dart';
import 'package:news_app/models/articles_response/Source.dart';
import 'package:news_app/models/source_response/Source_response.dart';
import 'package:provider/provider.dart';

import 'core/remote/local/prefs_manager.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await PrefsManager.init();
  // init Hive
  await Hive.initFlutter();
  await EasyLocalization.ensureInitialized();
  ApiManager.init();
  // register HiveAdapters
  Hive.registerAdapter(SourceResponseAdapter());
  Hive.registerAdapter(SourceAdapter());

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (context) => ThemeProvider()..initTheme(),
        ),
        ChangeNotifierProvider(create: (context) => CategoryProvider()),
        BlocProvider(create: (context) => ArticleCubit()),
        BlocProvider(create: (context) => LanguageCubit()),
      ],
      child: EasyLocalization(
        supportedLocales: [Locale("ar"), Locale("en")],
        path: 'assets/translation',
        // <-- change the path of the translation files
        fallbackLocale: Locale('en'),
        child: MyApp(),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    ThemeProvider provider = Provider.of<ThemeProvider>(context);
    return ScreenUtilInit(
      minTextAdapt: true,
      // for handle size of text to be suitable to screen size
      splitScreenMode: true,
      // handle size of screen according to split mode
      designSize: Size(393, 852),
      builder: (context, child) {
        return BlocBuilder<LanguageCubit, LanguageState>(
          builder: (context, state) {
            return MaterialApp(
              localizationsDelegates: context.localizationDelegates,
              supportedLocales: context.supportedLocales,
              locale: state.local,
              theme: AppTheme.lightTheme,
              darkTheme: AppTheme.darkTheme,
              themeMode: provider.theme,
              debugShowCheckedModeBanner: false,
              title: 'News_App',
              routes: {
                RoutesManager.home: (_) => MultiBlocProvider(
                  providers: [
                    BlocProvider(create: (_) => SearchCubit()),
                    BlocProvider(create: (_) => SearchArticleViewModel()),
                  ],
                  child: HomeScreen(),
                ),
                RoutesManager.web: (_) => ArticleWeb(),
              },
              initialRoute: RoutesManager.home,
            );
          },
        );
      },
    );
  }
}

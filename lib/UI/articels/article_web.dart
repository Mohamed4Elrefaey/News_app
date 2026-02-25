import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../core/Cubit/view_article_cubit.dart';

class ArticleWeb extends StatefulWidget {
  ArticleWeb({super.key});

  @override
  State<ArticleWeb> createState() => _ArticleWebState();
}

class _ArticleWebState extends State<ArticleWeb> {
  late WebViewController controller;
  bool isLoading = true;

  @override
  void initState() {
    // TODO: implement initState
    final article = context.read<ArticleCubit>().state;
    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (url) {
            setState(() {
              isLoading = true;
            });
          },
          onPageFinished: (url) {
            setState(() {
              isLoading = false;
            });
          },
        ),
      )
      ..loadRequest(Uri.parse(article?.url ?? ''));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            WebViewWidget(controller: controller),
            if (isLoading)
              Center(
                child: CircularProgressIndicator(
                  color: Colors.black,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

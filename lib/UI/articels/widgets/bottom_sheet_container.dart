import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_app/UI/articels/article_web.dart';
import 'package:news_app/core/Cubit/view_article_cubit.dart';
import 'package:news_app/core/resources/RoutesManager.dart';
import 'package:news_app/models/articles_response/Article.dart';

class BottomSheetContainer extends StatelessWidget {
  Article article;
  BottomSheetContainer({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    ArticleCubit articleCubit = BlocProvider.of<ArticleCubit>(context);
    return Padding(
      padding: REdgeInsets.only(
        right: 10,
        left: 10,
        top: 16,
        bottom: 32
      ),
      child: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.onPrimary,
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: REdgeInsets.all(8.0),
                child: ClipRRect(
                  borderRadius: BorderRadiusGeometry.circular(16),
                  clipBehavior: Clip.antiAlias,
                  child: CachedNetworkImage(
                    imageUrl: article.urlToImage ?? '',
                    placeholder: (context, url) => Center(
                      child: CircularProgressIndicator(
                        color: Theme.of(context).colorScheme.onPrimary,
                      ),
                    ),
                    errorWidget: (context, url, error) => Center(
                      child: Icon(Icons.error_outline_rounded, size: 40.sp),
                    ),
                    height: 220.h,
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),
                ),
              ),
              Padding(
                padding: REdgeInsets.all(8.0),
                child: Text(
                  maxLines: 4,
                  overflow: TextOverflow.ellipsis,
                  article.description ?? "",
                  style: Theme.of(context).textTheme.displaySmall,
                ),
              ),
              Padding(
                padding: REdgeInsets.all(8.0),
                child: SizedBox(
                  width: double.infinity,
                  height: 56.h,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                    ),
                    onPressed:() {
                      articleCubit.setArticle(article);
                      Navigator.pop(context);
                      Navigator.pushNamed(context,RoutesManager.web);
                    },
                    child: Text(
                      "View Full Article",
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

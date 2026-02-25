import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_app/UI/articels/widgets/bottom_sheet_container.dart';
import 'package:news_app/models/articles_response/Article.dart';
import 'package:timeago/timeago.dart' as timeago;

class ArticleItem extends StatelessWidget {
  Article article;

  ArticleItem({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => showBottomSheet(context, article) ,
      child: Container(
        height: 322.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: BoxBorder.all(color: Theme.of(context).colorScheme.onPrimary),
          color: Colors.transparent,
        ),
        child: Padding(
          padding: REdgeInsets.all(8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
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
              SizedBox(height: 10.h),
              Expanded(
                child: Text(
                  article.title ?? "",
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              SizedBox(height: 10.h),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      "By : ${article.author ?? "unknown"}",
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                  ),
                  Text(
                    timeago.format(DateTime.parse(article.publishedAt!)),
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<dynamic> showBottomSheet(BuildContext context ,  Article article)async {
    return showModalBottomSheet(
      backgroundColor: Colors.transparent,
        context: context,
        builder: (context) => BottomSheetContainer(article: article),
    );
  }

}

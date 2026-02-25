import 'package:dio/dio.dart';
import 'package:news_app/core/resources/AppConstance.dart';
import 'package:news_app/models/articles_response/Articles_response.dart';
import 'package:news_app/models/source_response/Source_response.dart';

class ApiManager {
  static late Dio dio;

  static init() {
    dio = Dio(BaseOptions(baseUrl: AppConstance.baseUrl));
  }

  static Future<SourceResponse> getSources(String category) async {
    var response = await dio.get(
      "/v2/top-headlines/sources",
      queryParameters: {"apiKey": AppConstance.apiKey, "category": category},
    );
    SourceResponse sourceResponse = SourceResponse.fromJson(response.data);
    return sourceResponse;
  }

  static Future<ArticlesResponse> getArticles(String sourceId) async {
    var response = await dio.get(
      "/v2/everything",
      queryParameters: {"apiKey": AppConstance.apiKey, "sources": sourceId},
    );
    ArticlesResponse articlesResponse = ArticlesResponse.fromJson(
      response.data,
    );
    return articlesResponse;
  }

  static Future<ArticlesResponse> getSearchArticles(String keyword) async {
    var response = await dio.get(
      "/v2/everything",
      queryParameters: {
        "apiKey": AppConstance.apiKey,
        "q": keyword,
        "page": 1,
        "pageSize": 20,
        "sortBy": "publishedAt",
      },
    );
    ArticlesResponse articlesResponse = ArticlesResponse.fromJson(
      response.data,
    );
    return articlesResponse;
  }
}

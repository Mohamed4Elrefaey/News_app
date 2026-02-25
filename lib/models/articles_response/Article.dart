import 'Source.dart';

/// source : {"id":"abc-news","name":"ABC News"}
/// author : "JONEL ALECCIA AP health writer"
/// title : "FDA to reassess the safety of BHA, a preservative used in popular snack foods"
/// description : "Federal health officials will reassess the safety of a chemical called BHA used in foods including potato chips, cereals, frozen meals and meat products"
/// url : "https://abcnews.go.com/Health/wireStory/fda-reassess-safety-bha-preservative-popular-snack-foods-130034738"
/// urlToImage : "https://i.abcnewsfe.com/a/879cb9d2-8805-4bc5-aafd-54450acc037e/wirestory_33c849e8ef1c67bf03b41c180ce05957_16x9.jpg?w=1600"
/// publishedAt : "2026-02-10T18:41:14Z"
/// content : "Federal health officials said Tuesday they will reassess the safety of a chemical called BHA used in foods including potato chips, cereals, frozen meals and meat products. \r\nThe U.S. Food and Drug Ad… [+1535 chars]"

class Article {
  Article({
      this.source, 
      this.author, 
      this.title, 
      this.description, 
      this.url, 
      this.urlToImage, 
      this.publishedAt, 
      this.content,});

  Article.fromJson(dynamic json) {
    source = json['source'] != null ? Source.fromJson(json['source']) : null;
    author = json['author'];
    title = json['title'];
    description = json['description'];
    url = json['url'];
    urlToImage = json['urlToImage'];
    publishedAt = json['publishedAt'];
    content = json['content'];
  }
  Source? source;
  String? author;
  String? title;
  String? description;
  String? url;
  String? urlToImage;
  String? publishedAt;
  String? content;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (source != null) {
      map['source'] = source?.toJson();
    }
    map['author'] = author;
    map['title'] = title;
    map['description'] = description;
    map['url'] = url;
    map['urlToImage'] = urlToImage;
    map['publishedAt'] = publishedAt;
    map['content'] = content;
    return map;
  }

}
import 'comments_model.dart';

/// ===============================
/// ARTICLE RESPONSE MODEL
/// ===============================
class ArticleResponse {
  final String title;
  final String? listType;
  final List<ArticleModel>? articleList;

  ArticleResponse({
    required this.title,
    this.listType,
    this.articleList,
  });

  factory ArticleResponse.fromJson(Map<String, dynamic> json) {
    return ArticleResponse(
      title: json['title'] ?? '',
      listType: json['listType'],
      articleList: json['articleList'] != null
          ? (json['articleList'] as List)
              .map((e) => ArticleModel.fromJson(e))
              .toList()
          : null,
    );
  }
}

/// ===============================
/// ARTICLE ITEM MODEL
/// ===============================
class ArticleModel {
  final String? imageAsset;
  final String? title;
  final String? subtitle;
  final String? articleContent;
  final String? time;

  final String? authorImage;
  final String? authorUserName;
  final String? authorName;
  final String? category;

  bool? isFollow;

  /// ❗ Keep comments but DO NOT parse yet
  List<CommentModel>? commentList;

  ArticleModel({
    this.imageAsset,
    this.title,
    this.subtitle,
    this.articleContent,
    this.time,
    this.authorImage,
    this.authorUserName,
    this.authorName,
    this.category,
    this.commentList,
    this.isFollow = false,
  });

  factory ArticleModel.fromJson(Map<String, dynamic> json) {
    return ArticleModel(
      imageAsset: json['imageAsset'],
      title: json['title'],
      subtitle: json['subtitle'],
      articleContent: json['articleContent'],
      time: json['time'],
      authorImage: json['authorImage'],
      authorUserName: json['authorUserName'],
      authorName: json['authorName'],
      category: json['category'],
      isFollow: json['isFollow'] ?? false,

      /// ✅ FIX: do NOT call CommentModel.fromJson
      /// Handle comments later when needed
      commentList: null,
    );
  }
}

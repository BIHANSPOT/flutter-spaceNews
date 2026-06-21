class Article {
  final int id;
  final String title;
  final String url;
  final String imageUrl;
  final String newsSite;
  final String summary;
  final DateTime publishedAt;

  Article({
    required this.id,
    required this.title,
    required this.url,
    required this.imageUrl,
    required this.newsSite,
    required this.summary,
    required this.publishedAt,
  });

  // Factory untuk parsing dari REST API JSON (Spaceflight News API v4)
  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      url: json['url'] ?? '',
      imageUrl: json['image_url'] ?? '',
      newsSite: json['news_site'] ?? '',
      summary: json['summary'] ?? '',
      publishedAt: json['published_at'] != null
          ? DateTime.parse(json['published_at'])
          : DateTime.now(),
    );
  }

  // Factory untuk parsing dari Firebase Firestore (Koleksi 'favorites')
  factory Article.fromFirestore(Map<String, dynamic> doc) {
    return Article(
      id: doc['articleId'] ?? 0,
      title: doc['title'] ?? '',
      url: doc['url'] ?? '',
      imageUrl: doc['imageUrl'] ?? '',
      newsSite: doc['newsSite'] ?? '',
      summary: doc['summary'] ?? '',
      publishedAt: doc['publishedAt'] != null
          ? DateTime.parse(doc['publishedAt'])
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toFirestore(String userId) {
    return {
      'userId': userId,
      'articleId': id,
      'title': title,
      'url': url,
      'imageUrl': imageUrl,
      'newsSite': newsSite,
      'summary': summary,
      'publishedAt': publishedAt.toIso8601String(),
      'savedAt': DateTime.now().toIso8601String(),
    };
  }
}

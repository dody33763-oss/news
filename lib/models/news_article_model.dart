class NewsArticle {
  final String title;
  final String author;
  final String timeAgo;
  final String imageUrl;
  final String content;
  final String? url;
  final String? description;
  final String? sourceName;
  final String? publishedAt;

  const NewsArticle({
    required this.title,
    required this.author,
    required this.timeAgo,
    required this.imageUrl,
    required this.content,
    this.url,
    this.description,
    this.sourceName,
    this.publishedAt,
  });

  factory NewsArticle.fromJson(Map<String, dynamic> json) {
    final publishedStr = json['publishedAt']?.toString() ?? '';
    String timeFormatted = 'Recently';

    if (publishedStr.isNotEmpty) {
      try {
        final publishedDate = DateTime.parse(publishedStr);
        final difference = DateTime.now().difference(publishedDate);
        if (difference.inMinutes < 60) {
          timeFormatted = '${difference.inMinutes < 1 ? 1 : difference.inMinutes} minutes ago';
        } else if (difference.inHours < 24) {
          timeFormatted = '${difference.inHours} hours ago';
        } else {
          timeFormatted = '${difference.inDays} days ago';
        }
      } catch (_) {
        timeFormatted = 'Recently';
      }
    }

    final sourceNameStr = json['source'] != null ? json['source']['name'] : null;
    final authorStr = (json['author'] != null && json['author'].toString().isNotEmpty)
        ? json['author']
        : (sourceNameStr ?? 'News');

    return NewsArticle(
      title: json['title'] ?? '',
      author: authorStr.toString(),
      timeAgo: timeFormatted,
      imageUrl: (json['urlToImage'] != null && json['urlToImage'].toString().isNotEmpty)
          ? json['urlToImage'].toString()
          : 'https://images.unsplash.com/photo-1506784983877-45594efa4cbe?auto=format&fit=crop&w=800&q=80',
      content: json['content'] ?? json['description'] ?? 'No detailed content available.',
      url: json['url']?.toString(),
      description: json['description']?.toString(),
      sourceName: sourceNameStr?.toString(),
      publishedAt: publishedStr,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'author': author,
      'timeAgo': timeAgo,
      'imageUrl': imageUrl,
      'content': content,
      'url': url,
      'description': description,
      'sourceName': sourceName,
      'publishedAt': publishedAt,
    };
  }
}

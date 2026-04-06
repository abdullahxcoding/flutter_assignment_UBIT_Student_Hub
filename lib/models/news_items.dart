class NewsItem {
  final String id;
  final String title;
  final String category;
  final String imageUrl;
  final DateTime publishedDate;
  final bool isFeatured;

  NewsItem({
    required this.id,
    required this.title,
    required this.category,
    required this.imageUrl,
    required this.publishedDate,
    this.isFeatured = false,
  });
}

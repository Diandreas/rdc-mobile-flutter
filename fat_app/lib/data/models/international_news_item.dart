class InternationalNewsItem {
  final String title;
  final String description;
  final String link;
  final String pubDate;
  final String? imageUrl;
  final String? source;
  final String? category;

  const InternationalNewsItem({
    required this.title,
    required this.description,
    required this.link,
    required this.pubDate,
    this.imageUrl,
    this.source,
    this.category,
  });
}

class NewsEntity {
  final String title;
  final String description;
  final String link;
  final String pubDate; // ✅ This field matches RSS “pubDate”

  NewsEntity({
    required this.title,
    required this.description,
    required this.link,
    required this.pubDate,
  });
}

import '../../domain/entities/news_entity.dart';

class NewsModel extends NewsEntity {
  NewsModel({
    required super.title,
    required super.link,
    required super.pubDate,
    required super.description,
  });

  factory NewsModel.fromXml(item) {
    return NewsModel(
      title: item.findElements('title').first.text,
      link: item.findElements('link').first.text,
      pubDate: item.findElements('pubDate').first.text,
      description: item.findElements('description').isNotEmpty
          ? item.findElements('description').first.text
          : '',
    );
  }
}

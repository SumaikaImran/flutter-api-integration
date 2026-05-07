import 'package:http/http.dart' as http;
import 'package:xml/xml.dart' as xml;
import '../models/news_model.dart';

class NewsRemoteDataSource {
 final String rssUrl =
  'https://news.google.com/rss/search?q=Pakistan+agriculture+policy+OR+farmers+prices';


  Future<List<NewsModel>> fetchFarmerNews() async {
    final response = await http.get(Uri.parse(rssUrl));

    if (response.statusCode == 200) {
      final document = xml.XmlDocument.parse(response.body);
      final items = document.findAllElements('item');
      return items.map((item) => NewsModel.fromXml(item)).toList();
    } else {
      throw Exception('Failed to load farmer news');
    }
  }
}

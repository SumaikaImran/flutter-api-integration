import '../entities/news_entity.dart';

abstract class PoliciesRepository {
  Future<List<NewsEntity>> getFarmerNews();
  Future<String> translateText(String text);
}

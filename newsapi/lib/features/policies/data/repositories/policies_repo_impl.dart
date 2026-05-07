import '../../domain/entities/news_entity.dart';
import '../../domain/repositories/policies_repository.dart';
import '../datasources/news_remote_data_source.dart';
import '../datasources/translate_remote_data_source.dart';

class PoliciesRepositoryImpl implements PoliciesRepository {
  final NewsRemoteDataSource newsDataSource;
  final TranslateRemoteDataSource translateDataSource;

  PoliciesRepositoryImpl(this.newsDataSource, this.translateDataSource);

  @override
  Future<List<NewsEntity>> getFarmerNews() async {
    return await newsDataSource.fetchFarmerNews();
  }

  @override
  Future<String> translateText(String text) async {
    return await translateDataSource.toUrdu(text);
  }
}

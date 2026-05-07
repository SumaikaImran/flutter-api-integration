import '../../domain/entities/news_entity.dart';
import '../../domain/repositories/policies_repository.dart';

class GetFarmerNewsUseCase {
  final PoliciesRepository repository;
  GetFarmerNewsUseCase(this.repository);

  Future<List<NewsEntity>> call() async {
    return await repository.getFarmerNews();
  }
}

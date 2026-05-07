import '../../domain/repositories/policies_repository.dart';

class TranslateToUrduUseCase {
  final PoliciesRepository repository;
  TranslateToUrduUseCase(this.repository);

  Future<String> call(String text) async {
    return await repository.translateText(text);
  }
}

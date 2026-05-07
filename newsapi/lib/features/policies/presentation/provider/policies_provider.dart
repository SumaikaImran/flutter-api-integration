import 'package:flutter/material.dart';
import '../../domain/entities/news_entity.dart';
import '../../domain/usecases/get_farmer_news.dart';
import '../../domain/usecases/translate_to_urdu.dart';

class PoliciesProvider extends ChangeNotifier {
  final GetFarmerNewsUseCase getFarmerNews;
  final TranslateToUrduUseCase translateToUrdu;

  List<NewsEntity> policies = [];
  bool isLoading = false;

  PoliciesProvider(this.getFarmerNews, this.translateToUrdu);

  Future<void> fetchPolicies() async {
    isLoading = true;
    notifyListeners();

    try {
      policies = await getFarmerNews.call();
    } catch (e) {
      print('Error fetching policies: $e');
    }

    isLoading = false;
    notifyListeners();
  }
}

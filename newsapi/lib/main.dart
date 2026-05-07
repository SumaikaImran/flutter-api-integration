import 'package:flutter/material.dart';
import 'package:newsapi/features/policies/presentation/pages/policies_screen.dart';
import 'package:provider/provider.dart';

import 'features/policies/data/datasources/news_remote_data_source.dart';
import 'features/policies/data/datasources/translate_remote_data_source.dart';
import 'features/policies/data/repositories/policies_repo_impl.dart';
import 'features/policies/domain/usecases/get_farmer_news.dart';
import 'features/policies/domain/usecases/translate_to_urdu.dart';
// import 'features/policies/presentation/pages/policies_page.dart';
import 'features/policies/presentation/provider/policies_provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  final GetFarmerNewsUseCase? getFarmerNews;
  final TranslateToUrduUseCase? translateToUrdu;

  const MyApp({super.key, this.getFarmerNews, this.translateToUrdu});

  @override
  Widget build(BuildContext context) {
    // ✅ Create fallback dependencies (used in both app and tests)
    final newsDataSource = NewsRemoteDataSource();
    final translateDataSource = TranslateRemoteDataSource();
    final repository = PoliciesRepositoryImpl(
      newsDataSource,
      translateDataSource,
    );

    final getFarmerNewsUseCase =
        getFarmerNews ?? GetFarmerNewsUseCase(repository);
    final translateToUrduUseCase =
        translateToUrdu ?? TranslateToUrduUseCase(repository);

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) =>
              PoliciesProvider(getFarmerNewsUseCase, translateToUrduUseCase),
        ),
      ],
      child: MaterialApp(
        title: 'Farmers Policy Updates',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.green,
          fontFamily: 'NotoNastaliqUrdu',
        ),
        home: const PoliciesPage(),
      ),
    );
  }
}

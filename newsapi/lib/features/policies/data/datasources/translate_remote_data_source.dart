import 'package:translator/translator.dart';

class TranslateRemoteDataSource {
  final _translator = GoogleTranslator();

  Future<String> toUrdu(String text) async {
    final translation = await _translator.translate(text, to: 'ur');
    return translation.text;
  }
}

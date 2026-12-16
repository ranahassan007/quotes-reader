import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/quote.dart';

class QuotesException implements Exception {
  QuotesException(this.message);
  final String message;
  @override
  String toString() => message;
}

class QuotesService {
  QuotesService._();
  static final QuotesService instance = QuotesService._();

  Future<List<Quote>> fetchQuotes({int limit = 30}) async {
    final uri = Uri.parse('https://dummyjson.com/quotes?limit=$limit');
    final response = await http.get(uri).timeout(const Duration(seconds: 12));
    if (response.statusCode != 200) {
      throw QuotesException('Quotes API error (${response.statusCode}).');
    }
    final json = jsonDecode(response.body) as Map<String, dynamic>;
    final list = json['quotes'] as List<dynamic>;
    return list
        .map((e) => Quote.fromDummyJson(e as Map<String, dynamic>))
        .toList();
  }
}

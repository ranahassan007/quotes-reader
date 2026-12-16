import 'package:flutter_test/flutter_test.dart';
import 'package:quotes_reader/models/quote.dart';

void main() {
  test('Quote maps DummyJSON and database rows', () {
    final quote = Quote.fromDummyJson({
      'id': 1,
      'quote': 'Stay hungry.',
      'author': 'Someone',
    });
    expect(quote.id, '1');
    expect(quote.content, 'Stay hungry.');

    final restored = Quote.fromMap(quote.toMap());
    expect(restored.author, 'Someone');
    expect(restored.id, '1');
  });
}

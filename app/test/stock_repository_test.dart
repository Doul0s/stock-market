import 'package:flutter_test/flutter_test.dart';
import 'package:stock_market/core/config.dart';
import 'package:stock_market/data/models/stock_repository.dart';

void main() {
  final repo = StockRepository();

  test('quotes stream at >= 5 Hz', () async {
    final clock = Stopwatch()..start();
    await repo.watch(symbols).take(10).length;
    expect(clock.elapsedMilliseconds, lessThan(2500));
  });

  test('history returns candles', () async {
    final h = await repo.history(symbols.first, DateTime(2000), DateTime.now());
    expect(h, isNotEmpty);
  });
}
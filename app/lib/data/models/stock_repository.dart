import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../core/config.dart';
import 'candle.dart';
import 'quote.dart';

class StockRepository {
  StockRepository({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  Future<dynamic> _get(String path) async {
    final res = await _client.get(Uri.parse('$baseUrl$path'));
    if (res.statusCode != 200) throw Exception('GET $path -> ${res.statusCode}');
    return jsonDecode(res.body);
  }

  Future<List<String>> allSymbols() async =>
      List<String>.from(await _get('/stocks_list'));

  Future<Quote> quote(String symbol) async => Quote.fromJson(
        symbol,
        await _get('/exchange_rate/$symbol') as Map<String, dynamic>,
      );

  Stream<Map<String, Quote>> watch(List<String> symbols) async* {
    final latest = <String, Quote>{};
    while (true) {
      final clock = Stopwatch()..start();
      await Future.wait(symbols.map((s) async {
        try {
          latest[s] = await quote(s);
        } catch (_) {}
      }));
      yield Map.unmodifiable(Map<String, Quote>.from(latest));
      final rest = pollInterval - clock.elapsed;
      if (rest > Duration.zero) await Future.delayed(rest);
    }
  }

  Future<List<Candle>> history(String symbol, DateTime start, DateTime end) async {
    String d(DateTime t) => t.toIso8601String().substring(0, 10);
    final json = await _get(
      '/hist/$symbol?start_date=${d(start)}&end_date=${d(end)}',
    ) as Map<String, dynamic>;
    return (json['values'] as List)
        .map((e) => Candle.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
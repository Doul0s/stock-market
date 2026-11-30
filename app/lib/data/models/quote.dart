import 'dart:io';

class Quote {
  const Quote(this.symbol, this.price, this.time);

  final String symbol;
  final double price;
  final DateTime time;

  factory Quote.fromJson(String symbol, Map<String, dynamic> j) => Quote(
        symbol,
        (j['rate'] as num).toDouble(),
        HttpDate.parse(j['datetime'] as String),
      );
}
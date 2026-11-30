import 'dart:io';

class Candle {
  const Candle(this.date, this.close);

  final DateTime date;
  final double close;

  factory Candle.fromJson(Map<String, dynamic> j) => Candle(
        HttpDate.parse(j['date'] as String),
        (j['close'] as num).toDouble(),
      );
}
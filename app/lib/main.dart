import 'package:flutter/material.dart';
import 'core/router.dart';

void main() => runApp(const StockMarketApp());

class StockMarketApp extends StatelessWidget {
  const StockMarketApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp.router(
        title: 'Stock Market',
        theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.green),
        routerConfig: router,
      );
}
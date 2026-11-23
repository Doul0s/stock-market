import 'package:flutter/material.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key, required this.symbol});

  final String symbol;

  @override
  Widget build(BuildContext context) =>
      Scaffold(body: Center(child: Text('History: $symbol')));
}
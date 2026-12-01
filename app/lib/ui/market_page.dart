import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../blocs/auth/auth_bloc.dart';
import '../blocs/market/market_bloc.dart';
import '../core/config.dart';

class MarketPage extends StatelessWidget {
  const MarketPage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: const Text('Market'),
          actions: [
            IconButton(
              icon: const Icon(Icons.account_balance_wallet),
              onPressed: () => context.push('/wallet'),
            ),
            IconButton(
              icon: const Icon(Icons.logout),
              onPressed: () => context.read<AuthBloc>().add(AuthLoggedOut()),
            ),
          ],
        ),
        body: ListView.separated(
          itemCount: symbols.length,
          separatorBuilder: (_, _) => const Divider(height: 1),
          itemBuilder: (_, i) => _QuoteTile(symbols[i]),
        ),
      );
}

class _QuoteTile extends StatelessWidget {
  const _QuoteTile(this.symbol);

  final String symbol;

  @override
  Widget build(BuildContext context) =>
      BlocSelector<MarketBloc, MarketState, (double?, double?)>(
        selector: (s) => (s.quotes[symbol]?.price, s.previous[symbol]?.price),
        builder: (context, p) {
          final (price, prev) = p;
          final color = price == null || prev == null || price == prev
              ? null
              : price > prev
                  ? Colors.green
                  : Colors.red;
          return ListTile(
            title: Text(symbol),
            trailing: Text(
              price == null ? '—' : '\$${price.toStringAsFixed(2)}',
              style: TextStyle(
                color: color,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
            onTap: () => context.push('/stock/$symbol'),
          );
        },
      );
}
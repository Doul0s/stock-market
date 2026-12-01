import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'blocs/auth/auth_bloc.dart';
import 'blocs/market/market_bloc.dart';
import 'core/router.dart';
import 'data/auth_repository.dart';
import 'data/models/stock_repository.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final auth = AuthBloc(AuthRepository())..add(AuthStarted());
  runApp(
    RepositoryProvider(
      create: (_) => StockRepository(),
      child: MultiBlocProvider(
        providers: [
          BlocProvider.value(value: auth),
          BlocProvider(create: (c) => MarketBloc(c.read())..add(MarketStarted())),
        ],
        child: StockMarketApp(buildRouter(auth)),
      ),
    ),
  );
}

class StockMarketApp extends StatelessWidget {
  const StockMarketApp(this.router, {super.key});

  final GoRouter router;

  @override
  Widget build(BuildContext context) => MaterialApp.router(
        title: 'Stock Market',
        theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.green),
        routerConfig: router,
      );
}
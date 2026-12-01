import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';
import '../blocs/auth/auth_bloc.dart';
import '../ui/history_page.dart';
import '../ui/login_page.dart';
import '../ui/market_page.dart';
import '../ui/wallet_page.dart';

class _Refresh extends ChangeNotifier {
  _Refresh(Stream<Object?> stream) {
    _sub = stream.listen((_) => notifyListeners());
  }

  late final StreamSubscription<Object?> _sub;

  @override
  void dispose() {
    _sub.cancel();
    super.dispose();
  }
}

GoRouter buildRouter(AuthBloc auth) => GoRouter(
      initialLocation: '/login',
      refreshListenable: _Refresh(auth.stream),
      redirect: (_, state) {
        final s = auth.state;
        if (s is AuthLoading) return null;
        final atLogin = state.matchedLocation == '/login';
        if (s is Authenticated) return atLogin ? '/market' : null;
        return atLogin ? null : '/login';
      },
      routes: [
        GoRoute(path: '/login', builder: (context, state) => const LoginPage()),
        GoRoute(path: '/market', builder: (context, state) => const MarketPage()),
        GoRoute(path: '/wallet', builder: (context, state) => const WalletPage()),
        GoRoute(
          path: '/stock/:symbol',
          builder: (_, s) => HistoryPage(symbol: s.pathParameters['symbol']!),
        ),
      ],
    );
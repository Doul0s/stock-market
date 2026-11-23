import 'package:go_router/go_router.dart';
import '../ui/history_page.dart';
import '../ui/login_page.dart';
import '../ui/market_page.dart';
import '../ui/wallet_page.dart';

final router = GoRouter(
  initialLocation: '/login',
  routes: [
    GoRoute(path: '/login', builder: (_, __) => const LoginPage()),
    GoRoute(path: '/market', builder: (_, __) => const MarketPage()),
    GoRoute(path: '/wallet', builder: (_, __) => const WalletPage()),
    GoRoute(
      path: '/stock/:symbol',
      builder: (_, s) => HistoryPage(symbol: s.pathParameters['symbol']!),
    ),
  ],
);
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/config.dart';
import '../../data/models/quote.dart';
import '../../data/models/stock_repository.dart';

sealed class MarketEvent {}

class MarketStarted extends MarketEvent {}

class MarketState extends Equatable {
  const MarketState([this.quotes = const {}, this.previous = const {}]);

  final Map<String, Quote> quotes;
  final Map<String, Quote> previous;

  @override
  List<Object?> get props => [quotes, previous];
}

class MarketBloc extends Bloc<MarketEvent, MarketState> {
  MarketBloc(this._repo) : super(const MarketState()) {
    on<MarketStarted>(
      (_, emit) => emit.forEach(
        _repo.watch(symbols),
        onData: (quotes) => MarketState(quotes, state.quotes),
      ),
    );
  }

  final StockRepository _repo;
}
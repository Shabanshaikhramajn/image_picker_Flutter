import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_ipker/bloc/countr/counter_event.dart';
import 'package:image_ipker/bloc/countr/counter_state.dart';

class CounterBloc extends Bloc<CounterEvent, CounterState> {
 
  CounterBloc(number) : super(const CounterState()) {
    on<Increment>(increment);
    on<Decrement>(decrement);
  }

  void increment(Increment event, Emitter<CounterState> emit) {
    int num = state.number + 1;
    emit(state.copyWith(number: num));
  }

  void decrement(Decrement event, Emitter<CounterState> emit) {
    int num = state.number + 1;
    emit(state.copyWith(number: num));
  }
}

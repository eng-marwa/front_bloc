import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:front_bloc/bloc/event.dart';
import 'package:front_bloc/bloc/state.dart';

class CounterBloc extends Bloc<CounterEvent, CounterState> {
  CounterBloc() : super(CounterState(0)) {
    on<IncrementEvent>(
      (event, emit) => emit(CounterState(state.counterValue + 2)),
    );
    on<DecrementEvent>(
      (event, emit) => state.counterValue > 0
          ? emit(CounterState(state.counterValue - 1))
          : emit(CounterState(0)),
    );
  }

  @override
  void onEvent(CounterEvent event) {
    print('Event: $event');
    super.onEvent(event);
  }

  @override
  void onTransition(Transition<CounterEvent, CounterState> transition) {
    print('Transition: ${transition.currentState.counterValue} -> ${transition.nextState.counterValue}');
    super.onTransition(transition);
  }
}

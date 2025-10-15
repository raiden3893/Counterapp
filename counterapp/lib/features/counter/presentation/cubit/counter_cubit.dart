import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/increment_counter.dart';
import '../../domain/usecases/decrement_counter.dart';
import '../../domain/usecases/reset_counter.dart';

/// CounterCubit ahora orquesta casos de uso del dominio.
/// La lógica "de verdad" vive en domain (SRP + DIP).
class CounterCubit extends Cubit<int> {
  final IncrementCounter _increment;
  final DecrementCounter _decrement;
  final ResetCounter _reset;

  CounterCubit({
    required IncrementCounter increment,
    required DecrementCounter decrement,
    required ResetCounter reset,
  }) : _increment = increment,
       _decrement = decrement,
       _reset = reset,
       super(0);

  void increment() => emit(_increment(state));
  void decrement() => emit(_decrement(state));
  void reset() => emit(_reset());
}

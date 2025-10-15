import 'package:flutter_test/flutter_test.dart';
import 'package:counterapp/features/counter/presentation/cubit/counter_cubit.dart';
import 'package:counterapp/features/counter/domain/usecases/increment_counter.dart';
import 'package:counterapp/features/counter/domain/usecases/decrement_counter.dart';
import 'package:counterapp/features/counter/domain/usecases/reset_counter.dart';

void main() {
  CounterCubit buildCubit() => CounterCubit(
    increment: const IncrementCounter(),
    decrement: const DecrementCounter(),
    reset: const ResetCounter(),
  );

  test('estado inicial debe ser 0', () {
    final cubit = buildCubit();
    expect(cubit.state, 0);
  });

  test('increment() debe pasar de 0 a 1', () {
    final cubit = buildCubit();
    cubit.increment();
    expect(cubit.state, 1);
  });

  test('decrement() no baja de 0', () {
    final cubit = buildCubit();
    cubit.decrement();
    expect(cubit.state, 0);
  });

  test('reset() vuelve a 0 desde 3', () {
    final cubit = buildCubit();
    cubit
      ..increment()
      ..increment()
      ..increment();
    expect(cubit.state, 3);
    cubit.reset();
    expect(cubit.state, 0);
  });
}

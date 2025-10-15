import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/counter_cubit.dart';
import '../../domain/usecases/increment_counter.dart';
import '../../domain/usecases/decrement_counter.dart';
import '../../domain/usecases/reset_counter.dart';
import '../widgets/counter_view.dart';

/// Inyectamos dependencias aquí.
/// Si más adelante usas un contenedor de inyección, será trivial moverlo.
class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CounterCubit(
        increment: const IncrementCounter(),
        decrement: const DecrementCounter(),
        reset: const ResetCounter(),
      ),
      child: const CounterView(),
    );
  }
}

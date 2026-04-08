import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../home/home_page.dart';
import 'splash_cubit.dart';
import 'splash_state.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => context.read<SplashCubit>().bootstrap());
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SplashCubit, SplashState>(
      listenWhen: (previous, current) =>
      previous.status != current.status &&
          current.status == SplashStatus.success,
      listener: (context, state) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => const HomePage()),
        );
      },
      child: Scaffold(
        body: Center(
          child: BlocBuilder<SplashCubit, SplashState>(
            builder: (context, state) {
              switch (state.status) {
                case SplashStatus.initial:
                case SplashStatus.loading:
                  return const Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CircularProgressIndicator(),
                      SizedBox(height: 16),
                      Text('Importando localizations...'),
                    ],
                  );
                case SplashStatus.success:
                  return Text(
                    'Importadas ${state.importedCount} entradas',
                  );
                case SplashStatus.error:
                  return Text('Erro: ${state.errorMessage}');
              }
            },
          ),
        ),
      ),
    );
  }
}
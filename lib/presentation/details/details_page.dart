import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'details_cubit.dart';
import 'details_state.dart';

class DetailsPage extends StatefulWidget {
  const DetailsPage({super.key});

  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => context.read<DetailsCubit>().load());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Details')),
      body: BlocBuilder<DetailsCubit, DetailsState>(
        builder: (context, state) {
          if (state.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.errorMessage != null) {
            return Center(child: Text('Erro: ${state.errorMessage}'));
          }

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                state.title,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 16),
              const Text('Leitura parcial do namespace details'),
              const SizedBox(height: 12),
              ...state.partialItems.map((item) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(item),
              )),
            ],
          );
        },
      ),
    );
  }
}
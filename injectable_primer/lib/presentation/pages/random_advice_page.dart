import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../blocs/cubit/random_advice_cubit.dart';

class RandomAdvicePage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Random Advice")),
      body: BlocBuilder<RandomAdviceCubit, String>(
        builder: (context, state) {
          return Center(
            child: Text(
              state,
              style: Theme.of(context).textTheme.headlineSmall,
              textAlign: .center,
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.read<RandomAdviceCubit>().getRandomAdvice();
        },
        child: Icon(Icons.refresh),
      ),
    );
  }
}

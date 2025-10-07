import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:front_bloc/bloc/bloc.dart';
import 'package:front_bloc/bloc/event.dart';

class MySecondPage extends StatelessWidget {
  const MySecondPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('You have pushed the button this many times:'),

            ElevatedButton(onPressed: ()=>Navigator.pop(context), child: Text('Go to home page')),
          ],
        ),
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          FloatingActionButton(heroTag: 'btn1',
            onPressed: () {
              context.read<CounterBloc>().add(DecrementEvent());
            },
            tooltip: 'Increment',
            child: const Icon(Icons.remove),
          ),
          FloatingActionButton(heroTag: 'btn2',
            onPressed: () {
              BlocProvider.of<CounterBloc>(
                context,
                listen: false,
              ).add(IncrementEvent());
            },
            tooltip: 'Decrement',
            child: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}

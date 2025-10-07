import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:front_bloc/bloc/bloc.dart';
import 'package:front_bloc/bloc/event.dart';
import 'package:front_bloc/bloc/state.dart';
import 'package:front_bloc/second.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('You have pushed the button this many times:'),
            BlocSelector<CounterBloc, CounterState,int>(selector: (state) => state.counterValue ,
              builder: (context, state) {
                print('Rebuilding Text Widget $state');
                return Text(
                  '$state',
                  style: Theme.of(context).textTheme.headlineMedium,
                );
              },
            ),
            BlocSelector<CounterBloc, CounterState,bool>(selector: (state) => state.isEven(),
              builder: (context, state) {
                print(
                  'Rebuilding Text Widget ${state ? 'Even' : 'Odd'}',
                );
                return Text(
                  state ? 'Even' : 'Odd',
                  style: Theme.of(context).textTheme.headlineMedium,
                );
              },
            ),
            BlocListener<CounterBloc,CounterState>(listener: (context, state) {
              if(state.counterValue == 5){
                context.read<CounterBloc>().close();
              }
            },child: Text(''),),
            ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => MySecondPage()),
              ),
              child: Text('Go to second page'),
            ),
          ],
        ),
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          FloatingActionButton(
            heroTag: 'hero1',
            onPressed: () {
              context.read<CounterBloc>().add(DecrementEvent());
            },
            tooltip: 'Increment',
            child: const Icon(Icons.remove),
          ),
          FloatingActionButton(
            heroTag: 'hero2',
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

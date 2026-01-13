import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'counter_provider.dart';

class CounterScreen extends StatelessWidget {
  const CounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          FloatingActionButton(
              onPressed: (){
                context.read<CounterProvider>().decrement();
              },
            child: Icon(Icons.remove),
          ),
          FloatingActionButton(
              onPressed: (){
                context.read<CounterProvider>().increment();
              },
            child: Icon(Icons.add),
          )
        ],
      ),
      body: Center(
        child: Text(
         'Count: ${context
              .watch<CounterProvider>()
              .count
              .toString()}',
          style: TextStyle(fontSize: 40),
        ),
      )
    );
  }
}
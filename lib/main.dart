import 'package:flutter/material.dart';
import 'package:flutter_provider/counter_screen.dart';
import 'package:provider/provider.dart';

import 'counter_provider.dart';
void main (){
  runApp(MultiProvider(providers:
  [
    ChangeNotifierProvider(create: (context)=>CounterProvider())
  ],
    child: MyApp(),
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: CounterScreen(),
    );
  }
}

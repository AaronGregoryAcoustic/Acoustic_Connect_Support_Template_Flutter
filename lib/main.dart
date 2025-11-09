import 'package:flutter/material.dart';
import 'package:connect_flutter_plugin/connect_flutter_plugin.dart';
import 'widgets/app_wrapper.dart';

void main() {
  runApp(Connect(child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Support Sample App',
      debugShowCheckedModeBanner: false,
      navigatorObservers: [Connect.loggingNavigatorObserver],
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return AppWrapper(
      child: Column(
        children: [
          // ==========================================
          // ADD YOUR CUSTOM REPRODUCTION CODE BELOW
          // ==========================================

          const SizedBox(height: 20),
          Text(
            'Open main.dart and add your reproduction code here',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Colors.grey,
                  fontStyle: FontStyle.italic,
                ),
          ),

          // ==========================================
          // ADD YOUR CUSTOM REPRODUCTION CODE ABOVE
          // ==========================================
        ],
      ),
    );
  }
}

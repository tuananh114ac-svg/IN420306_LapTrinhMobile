import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'controllers/container_dimension_controller.dart';
import 'screens/page1_screen.dart';
import 'screens/page2_screen.dart';
import 'screens/page3_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ContainerDimensionController(),
      child: const Lab3App(),
    ),
  );
}

class Lab3App extends StatelessWidget {
  const Lab3App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Thực hành 3',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const Page1Screen(),
        '/second': (context) => const Page2Screen(),
        '/third': (context) => const Page3Screen(),
      },
    );
  }
}
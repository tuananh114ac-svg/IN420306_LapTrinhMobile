import 'package:flutter/material.dart';
import 'page3_screen.dart';

class Page2Screen extends StatelessWidget {
  const Page2Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Page 2')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute<void>(builder: (_) => const Page3Screen()),
            );
          },
          child: const Text('Sang Page 3 (MaterialPageRoute)'),
        ),
      ),
    );
  }
}
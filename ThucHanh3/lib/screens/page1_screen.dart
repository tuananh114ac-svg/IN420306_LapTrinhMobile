import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../controllers/container_dimension_controller.dart';

class Page1Screen extends StatefulWidget {
  const Page1Screen({super.key});

  @override
  State<Page1Screen> createState() => _Page1ScreenState();
}

class _Page1ScreenState extends State<Page1Screen> {
  final TextEditingController _radiusController =
  TextEditingController(text: '50');

  @override
  void dispose() {
    _radiusController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Page 1')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Consumer<ContainerDimensionController>(
              builder: (context, controller, _) {
                final size = controller.radius * 2;
                return Column(
                  children: [
                    Center(
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        width: size,
                        height: size,
                        decoration: BoxDecoration(
                          color: Colors.indigo,
                          borderRadius:
                          BorderRadius.circular(controller.radius),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          'r=${controller.radius.toStringAsFixed(0)}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Bán kính hiện tại: ${controller.radius.toStringAsFixed(0)} px',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _radiusController,
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      decoration: const InputDecoration(
                        labelText: 'Nhập bán kính (10 - 200)',
                        border: OutlineInputBorder(),
                      ),
                      onChanged: (_) => controller.clearError(),
                    ),
                    if (controller.errorMessage != null) ...[
                      const SizedBox(height: 6),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          controller.errorMessage!,
                          style: const TextStyle(
                            color: Colors.red,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ],
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: () {
                        FocusScope.of(context).unfocus();
                        controller.updateRadius(_radiusController.text);
                      },
                      child: const Text('Cập nhật'),
                    ),
                  ],
                );
              },
            ),
            const Divider(height: 36),
            ElevatedButton.icon(
              onPressed: () => Navigator.pushNamed(context, '/second'),
              icon: const Icon(Icons.arrow_forward),
              label: const Text('Sang Page 2 (pushNamed)'),
            ),
          ],
        ),
      ),
    );
  }
}
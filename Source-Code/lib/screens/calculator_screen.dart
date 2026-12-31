import 'package:material_ui/material_ui.dart';

class CalculatorScreen extends StatelessWidget {
  const CalculatorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Toll estimator')),
      body: const Center(child: Text('Estimate highway tolls')),
    );
  }
}

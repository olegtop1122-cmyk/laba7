import 'package:flutter/material.dart';

class RoundedConfigurator extends StatefulWidget {
  const RoundedConfigurator({super.key});

  @override
  State<RoundedConfigurator> createState() => _RoundedConfiguratorState();
}

class _RoundedConfiguratorState extends State<RoundedConfigurator> {
  double topLeft = 0;
  double topRight = 0;
  double bottomLeft = 0;
  double bottomRight = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Конфігуратор заокруглення кутів")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 20),
            Center(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(topLeft),
                    topRight: Radius.circular(topRight),
                    bottomLeft: Radius.circular(bottomLeft),
                    bottomRight: Radius.circular(bottomRight),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),
            Expanded(
              child: ListView(
                children: [
                  _buildSlider("Верхній лівий", topLeft, (value) {
                    setState(() => topLeft = value);
                  }),
                  _buildSlider("Верхній правий", topRight, (value) {
                    setState(() => topRight = value);
                  }),
                  _buildSlider("Нижній лівий", bottomLeft, (value) {
                    setState(() => bottomLeft = value);
                  }),
                  _buildSlider("Нижній правий", bottomRight, (value) {
                    setState(() => bottomRight = value);
                  }),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSlider(String label, double value, ValueChanged<double> onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        Slider(
          value: value,
          min: 0,
          max: 75,
          divisions: 15,
          label: value.round().toString(),
          onChanged: onChanged,
        ),
      ],
    );
  }
}

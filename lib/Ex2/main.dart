import 'package:flutter/material.dart';
void main() {
  runApp(const MyApp());
}

enum ButtonType{primary, secondary, disabled}
enum IconPosition{left, right}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CustomButtonDemo(),
    );
  }
}
class CustomButtonDemo extends StatelessWidget {
  const CustomButtonDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Custom Button"),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 217, 233, 231),
      ),
      body:Padding(
        padding: const EdgeInsets.all(50.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children:[
            CustomButton(
              label: "Submit",
              icon: Icons.check,
              type: ButtonType.primary,
              iconPosition: IconPosition.left,
            ),
            const SizedBox(height: 20),
            CustomButton(
              label:"Time",
              icon: Icons.access_time,
              type: ButtonType.secondary,
              iconPosition: IconPosition.right,
            ),
            const SizedBox(height: 20),
            CustomButton(
              label: "Account",
              icon: Icons.block,
              type: ButtonType.disabled,
            ),
          ],
        ),
      ),
    );
  }
}
class CustomButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final IconPosition iconPosition;
  final ButtonType type;

  const CustomButton({super.key, required this.label, required this.icon, this.iconPosition = IconPosition.left, this.type = ButtonType.primary});

  Color _getColor() {
    switch (type) {
      case ButtonType.primary:
        return Colors.blue;
      case ButtonType.secondary:
        return Colors.green;
      case ButtonType.disabled:
        return Colors.grey;
    }
  }
  @override
  Widget build(BuildContext context) {
    final color = _getColor();
    return Container(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
      child:Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (iconPosition == IconPosition.left) ...[
            Icon(icon, color: Colors.white),
            const SizedBox(width: 20),
          ],
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
            ),
          ),
          if (iconPosition == IconPosition.right) ...[
            const SizedBox(width: 20),
            Icon(icon, color: Colors.white),
          ],
        ],
      )
    );
  }
}
import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  final title = "Indoor-Bouldern";

  final description =
      "Indoor-Bouldern ist eine Form des Kletterns an niedrigeren künstlichen Wänden, bei der keine Seile oder Gurte verwendet werden. Dicke Matten sorgen für Sicherheit, während Kletternde markierte Routen, sogenannte „Boulderprobleme“, lösen. Dabei werden Kraft, Balance, Beweglichkeit und Köpfchen trainiert – ideal für Einsteiger, gesellig und ein gutes Ganzkörpertraining.";

  final imagePath = "assets/element-boulders-small.jpg";

  final imageSource = "Bildquelle: Element Boulders";

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(
        body: SafeArea(child: Center(child: Text('Hello World!'))),
      ),
    );
  }
}

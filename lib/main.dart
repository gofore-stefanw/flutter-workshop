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
    return MaterialApp(
      home: Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              Heading(title: title),
              HeadingImage(imagePath: imagePath, imageSource: imageSource),
              InteractionRow(),
              Description(description: description),
            ],
          ),
        ),
      ),
    );
  }
}

class Description extends StatelessWidget {
  const Description({super.key, required this.description});

  final String description;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Container(
        color: Colors.grey.shade200,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Text(description, style: TextStyle(fontSize: 16)),
        ),
      ),
    );
  }
}

class InteractionRow extends StatelessWidget {
  const InteractionRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          LabelledIcon(icon: Icons.thumb_up_outlined, text: "185 Likes"),
          LabelledIcon(icon: Icons.comment_outlined, text: "25 Kommentare"),
          LabelledIcon(icon: Icons.share_outlined, text: "Teilen"),
        ],
      ),
    );
  }
}

class LabelledIcon extends StatelessWidget {
  const LabelledIcon({super.key, required this.icon, this.text});

  final String? text;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Column(children: [Icon(icon), Text(text ?? "")]);
  }
}

class HeadingImage extends StatelessWidget {
  const HeadingImage({
    super.key,
    required this.imagePath,
    required this.imageSource,
  });

  final String imagePath;
  final String imageSource;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image(image: AssetImage(imagePath)),
        Positioned(
          bottom: 8,
          right: 8,
          child: Container(
            color: Colors.black.withAlpha(150),
            padding: const EdgeInsets.all(8.0),
            child: Text(
              imageSource,
              style: TextStyle(color: Colors.white, fontSize: 12),
            ),
          ),
        ),
      ],
    );
  }
}

class Heading extends StatelessWidget {
  const Heading({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Container(
        color: Colors.grey.shade700,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Center(
            child: Text(
              title,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

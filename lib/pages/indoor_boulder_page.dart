import 'package:flutter/material.dart';
import 'package:device_management/pages/widgets/description.dart';
import 'package:device_management/pages/widgets/heading.dart';
import 'package:device_management/pages/widgets/heading_image.dart';
import 'package:device_management/pages/widgets/interaction_row.dart';

class IndoorBoulderPage extends StatelessWidget {
  const IndoorBoulderPage({super.key});

  final title = "Indoor-Bouldern";

  final description =
      "Indoor-Bouldern ist eine Form des Kletterns an niedrigeren künstlichen Wänden, bei der keine Seile oder Gurte verwendet werden. Dicke Matten sorgen für Sicherheit, während Kletternde markierte Routen, sogenannte „Boulderprobleme“, lösen. Dabei werden Kraft, Balance, Beweglichkeit und Köpfchen trainiert – ideal für Einsteiger, gesellig und ein gutes Ganzkörpertraining.";

  final imagePath = "assets/element-boulders-small.jpg";

  final imageSource = "Bildquelle: Element Boulders";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Heading(title: title),
            HeadingImage(imagePath: imagePath, imageSource: imageSource),
            InteractionRow(likeText: "185 Likes", commentText: "25 Kommentare"),
            Description(description: description),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:device_management/pages/widgets/description.dart';
import 'package:device_management/pages/widgets/heading.dart';
import 'package:device_management/pages/widgets/heading_image.dart';
import 'package:device_management/pages/widgets/interaction_row.dart';

class OutdoorBoulderPage extends StatelessWidget {
  const OutdoorBoulderPage({super.key});

  final title = "Outdoor-Bouldern";

  final description =
      "Outdoor-Bouldern ist eine Form des Kletterns an natürlichen Felsen in Absprunghöhe, bei der keine Seile oder Gurte verwendet werden. Crashpads und Spotter sorgen für mehr Sicherheit, während Kletternde kurze, anspruchsvolle Routen, sogenannte „Boulderprobleme“, lösen. Dabei werden Kraft, Balance, Beweglichkeit und Köpfchen trainiert – ideal für Naturfreunde, gesellig und ein intensives Ganzkörpertraining im Freien.";

  final imagePath = "assets/outdoor-bouldering-small.jpg";

  final imageSource = "Bildquelle: Unsplash, Sophie Grieve-Williams";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Heading(title: title),
            HeadingImage(imagePath: imagePath, imageSource: imageSource),
            InteractionRow(likeText: "78 Likes", commentText: "3 Kommentare"),
            Description(description: description),
          ],
        ),
      ),
    );
  }
}

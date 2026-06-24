import 'package:flutter/material.dart';
import 'package:device_management/pages/widgets/description.dart';
import 'package:device_management/pages/widgets/heading.dart';
import 'package:device_management/pages/widgets/heading_image.dart';
import 'package:device_management/pages/widgets/interaction_row.dart';

class CyclingPage extends StatelessWidget {
  const CyclingPage({super.key});

  final title = "Radfahren";

  final description =
      "Radfahren ist eine vielseitige Sportart, die drinnen oder draußen ausgeübt werden kann und sowohl für Alltag, Freizeit als auch Training geeignet ist. Dabei werden Ausdauer, Beinkraft, Balance und Koordination trainiert, während man Strecken in eigenem Tempo zurücklegt. Es ist einsteigerfreundlich, gelenkschonend und eine gute Möglichkeit, Fitness, Naturerlebnis und Mobilität zu verbinden.";

  final imagePath = "assets/cycling-small.jpg";

  final imageSource = "Bildquelle: Unsplash, Coen van de Broek";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Heading(title: title),
            HeadingImage(imagePath: imagePath, imageSource: imageSource),
            InteractionRow(likeText: "578 Likes", commentText: "67 Kommentare"),
            Description(description: description),
          ],
        ),
      ),
    );
  }
}

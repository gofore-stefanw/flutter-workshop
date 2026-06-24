import 'package:flutter/material.dart';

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
        Image(
          image: AssetImage(imagePath),
          fit: BoxFit.cover,
          width: double.infinity,
          height: 350,
        ),
        Positioned(
          bottom: 8,
          right: 8,
          child: Container(
            color: Colors.black.withAlpha(150),
            padding: const EdgeInsets.all(8.0),
            child: Text(
              imageSource,
              style: const TextStyle(color: Colors.white, fontSize: 12),
            ),
          ),
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';

class InteractionRow extends StatelessWidget {
  const InteractionRow({
    super.key,
    required this.likeText,
    required this.commentText,
  });

  final String likeText;
  final String commentText;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _LabelledIcon(icon: Icons.thumb_up_outlined, text: likeText),
          _LabelledIcon(icon: Icons.comment_outlined, text: commentText),
          const _LabelledIcon(icon: Icons.share_outlined, text: "Teilen"),
        ],
      ),
    );
  }
}

class _LabelledIcon extends StatelessWidget {
  const _LabelledIcon({required this.icon, this.text});

  final String? text;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Column(children: [Icon(icon), Text(text ?? "")]);
  }
}

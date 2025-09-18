import 'package:flutter/material.dart';

class HighlightedText extends StatelessWidget {
  final String text;
  final String? query;
  final TextStyle? style;
  final Color? highlightColor;
  final int? maxLines;
  final TextOverflow? overflow;
  final TextAlign? textAlign;

  const HighlightedText({
    super.key,
    required this.text,
    this.query,
    this.style,
    this.highlightColor,
    this.maxLines,
    this.overflow,
    this.textAlign,
  });

  @override
  Widget build(BuildContext context) {
    if (query == null || query!.isEmpty) {
      return Text(
        text,
        style: style,
        maxLines: maxLines,
        overflow: overflow,
        textAlign: textAlign,
      );
    }

    final List<TextSpan> spans = [];
    final String lowerText = text.toLowerCase();
    final String lowerQuery = query!.toLowerCase();
    int start = 0;

    while (start < text.length) {
      final int index = lowerText.indexOf(lowerQuery, start);
      if (index == -1) {
        // Pas d'autre occurrence trouvée
        spans.add(TextSpan(
          text: text.substring(start),
          style: style,
        ));
        break;
      }

      // Ajouter le texte avant la correspondance
      if (index > start) {
        spans.add(TextSpan(
          text: text.substring(start, index),
          style: style,
        ));
      }

      // Ajouter le texte en surbrillance
      spans.add(TextSpan(
        text: text.substring(index, index + query!.length),
        style: (style ?? const TextStyle()).copyWith(
          backgroundColor: highlightColor ?? Colors.yellow.withOpacity(0.3),
          fontWeight: FontWeight.bold,
        ),
      ));

      start = index + query!.length;
    }

    return RichText(
      text: TextSpan(children: spans),
      maxLines: maxLines,
      overflow: overflow ?? TextOverflow.clip,
      textAlign: textAlign ?? TextAlign.start,
    );
  }
}
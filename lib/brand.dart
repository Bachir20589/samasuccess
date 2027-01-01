import 'package:flutter/material.dart';

const navy = Color(0xFF0D1B4C);
const green = Color(0xFF16A34A);
const yellow = Color(0xFFFDB813);

/// « Planifie • Concentre-toi • Réussis » aux couleurs du logo.
class Slogan extends StatelessWidget {
  const Slogan({super.key, this.size = 18});

  final double size;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    TextSpan word(String text, Color color) =>
        TextSpan(text: text, style: TextStyle(color: color));
    const dot = TextSpan(text: '  •  ', style: TextStyle(color: yellow));
    return Text.rich(
      TextSpan(
        style: TextStyle(
            fontFamily: 'Poppins',
            fontWeight: FontWeight.bold,
            fontSize: size),
        children: [
          word('Planifie', dark ? const Color(0xFF7DD3FC) : navy),
          dot,
          word('Concentre-toi', dark ? const Color(0xFF4ADE80) : green),
          dot,
          word('Réussis',
              dark ? const Color(0xFFFCD34D) : const Color(0xFFB45309)),
        ],
      ),
      textAlign: TextAlign.center,
    );
  }
}

import 'package:flutter/material.dart';

class StartScreen extends StatelessWidget {
  const StartScreen(this.onStart, {super.key});

  final void Function() onStart;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const _QuizArtwork(),
          const SizedBox(height: 56),
          const Text(
            'Learn Flutter the fun way!',
            style: TextStyle(
              color: Color.fromARGB(255, 237, 223, 252),
              fontSize: 24,
            ),
          ),
          const SizedBox(height: 30),
          OutlinedButton.icon(
            onPressed: onStart,
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.white,
              side: const BorderSide(
                color: Color.fromARGB(90, 255, 255, 255),
              ),
            ),
            icon: const Icon(Icons.arrow_right_alt),
            label: const Text('Start Quiz'),
          ),
        ],
      ),
    );
  }
}

class _QuizArtwork extends StatelessWidget {
  const _QuizArtwork();

  @override
  Widget build(BuildContext context) {
    const sideMark = TextStyle(
      color: Color.fromARGB(190, 255, 255, 255),
      fontSize: 72,
      fontWeight: FontWeight.w600,
      height: 1,
    );

    return SizedBox(
      width: 260,
      height: 230,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            top: 10,
            left: 22,
            child: Transform.rotate(
              angle: -0.4,
              child: Text('?', style: sideMark),
            ),
          ),
          Positioned(
            top: 0,
            child: Text(
              '?',
              style: TextStyle(
                color: Color.fromARGB(220, 255, 255, 255),
                fontSize: 86,
                fontWeight: FontWeight.w600,
                height: 1,
              ),
            ),
          ),
          Positioned(
            top: 10,
            right: 22,
            child: Transform.rotate(
              angle: 0.4,
              child: Text('?', style: sideMark),
            ),
          ),
          Positioned(
            bottom: 0,
            child: ColorFiltered(
              colorFilter: ColorFilter.mode(
                Color.fromARGB(210, 255, 255, 255),
                BlendMode.srcIn,
              ),
              child: FlutterLogo(
                size: 118,
                style: FlutterLogoStyle.markOnly,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

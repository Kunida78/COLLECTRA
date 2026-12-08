// Animated starfield background — port of the canvas #stars from the mockup.
import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'collectra_theme.dart';

/// Radial nebula glows + drifting stars behind the app content.
class StarfieldScaffold extends StatefulWidget {
  const StarfieldScaffold({super.key, required this.child});
  final Widget child;

  @override
  State<StarfieldScaffold> createState() => _StarfieldScaffoldState();
}

class _StarfieldScaffoldState extends State<StarfieldScaffold>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final List<_Star> _stars;
  final _rng = math.Random(7);

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(seconds: 6))
      ..repeat();
    _stars = List.generate(110, (_) => _Star.random(_rng));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: CollectraColors.bg,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // nebula glows
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: Alignment(-0.7, -1),
                radius: 1.1,
                colors: [
                  Color(0x472563EB), // blue .28
                  Colors.transparent,
                ],
              ),
            ),
          ),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: Alignment(0.9, -0.6),
                radius: 0.9,
                colors: [
                  Color(0x4D9333EA), // purple .3
                  Colors.transparent,
                ],
              ),
            ),
          ),
          // stars
          AnimatedBuilder(
            animation: _ctrl,
            builder: (context, _) => CustomPaint(
              painter: _StarsPainter(_stars, _ctrl.value),
            ),
          ),
          widget.child,
        ],
      ),
    );
  }
}

class _Star {
  _Star({
    required this.x,
    required this.y,
    required this.r,
    required this.speed,
    required this.phase,
  });

  factory _Star.random(math.Random rng) => _Star(
        x: rng.nextDouble(),
        y: rng.nextDouble(),
        r: rng.nextDouble() * 1.4 + 0.4,
        speed: rng.nextDouble() * 0.05 + 0.02,
        phase: rng.nextDouble() * math.pi * 2,
      );

  double x, y, r, speed, phase;
}

class _StarsPainter extends CustomPainter {
  _StarsPainter(this.stars, this.t);
  final List<_Star> stars;
  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    for (final s in stars) {
      final y = (s.y - t * s.speed) % 1.0;
      final twinkle = 0.4 + 0.5 * math.sin(t * math.pi * 2 + s.phase);
      final paint = Paint()
        ..color = (s.r > 1.2 ? CollectraColors.gold : CollectraColors.silver)
            .withValues(alpha: twinkle.clamp(0.0, 1.0));
      canvas.drawCircle(Offset(s.x * size.width, y * size.height), s.r, paint);
    }
  }

  @override
  bool shouldRepaint(_StarsPainter oldDelegate) => true;
}

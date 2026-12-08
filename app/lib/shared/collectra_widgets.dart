// Shared Collectra UI widgets: glass panel, gradient buttons, holo card frame.
import 'dart:ui';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import 'collectra_theme.dart';

/// Frosted glass panel — the `.g` class from the web mockup.
class GlassPanel extends StatelessWidget {
  const GlassPanel({super.key, required this.child, this.padding});
  final Widget child;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
        child: Container(
          padding: padding ?? const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: CollectraColors.glass,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: CollectraColors.line),
            boxShadow: const [
              BoxShadow(
                  color: Colors.black54, blurRadius: 40, offset: Offset(0, 18),
                  spreadRadius: -12),
            ],
          ),
          child: child,
        ),
      ),
    );
  }
}

/// Primary gradient pill button — the `.btn` class.
class GradientButton extends StatelessWidget {
  const GradientButton({
    super.key,
    required this.label,
    this.onPressed,
    this.icon,
    this.gold = false,
  });
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool gold;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: gold ? CollectraColors.goldGradient : CollectraColors.buttonGradient,
        borderRadius: BorderRadius.circular(999),
        boxShadow: [
          BoxShadow(
            color: gold
                ? CollectraColors.gold.withValues(alpha: 0.4)
                : CollectraColors.purple.withValues(alpha: 0.5),
            blurRadius: 24,
            offset: const Offset(0, 8),
            spreadRadius: -6,
          ),
        ],
      ),
      child: FilledButton.icon(
        style: FilledButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          foregroundColor:
              gold ? CollectraColors.bg : Colors.white,
        ),
        onPressed: onPressed,
        icon: icon != null ? Icon(icon, size: 18) : null,
        label: Text(label),
      ),
    );
  }
}

/// Holo-foil card frame: gradient border, glare overlay, name plate.
/// Mirrors the `.card` CSS with its foil/glare layers.
class HoloCard extends StatelessWidget {
  const HoloCard({
    super.key,
    required this.name,
    required this.setId,
    required this.rarity,
    this.imageUrl,
    this.onTap,
    this.height = 210,
  });

  final String name;
  final String setId;
  final String rarity;
  final String? imageUrl;
  final VoidCallback? onTap;
  final double height;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AspectRatio(
        aspectRatio: 5 / 7,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [CollectraColors.silver, Color(0xFF64748B), CollectraColors.gold],
            ),
            boxShadow: [
              BoxShadow(
                color: CollectraColors.purple.withValues(alpha: 0.45),
                blurRadius: 28,
                offset: const Offset(0, 14),
                spreadRadius: -8,
              ),
            ],
          ),
          padding: const EdgeInsets.all(6),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(9),
            child: Stack(
              fit: StackFit.expand,
              children: [
                // card image / celestial placeholder
                if (imageUrl != null)
                  CachedNetworkImage(
                    imageUrl: imageUrl!,
                    fit: BoxFit.cover,
                    placeholder: (_, __) => Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Color(0xFF0B1030), CollectraColors.purple],
                        ),
                      ),
                      child: const Center(
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                    ),
                    errorWidget: (_, __, ___) => _celestialFill(),
                  )
                else
                  _celestialFill(),
                // foil shimmer
                Positioned.fill(
                  child: IgnorePointer(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          stops: const [0.2, 0.35, 0.5, 0.65, 0.8],
                          colors: [
                            Colors.transparent,
                            Colors.pinkAccent.withValues(alpha: 0.28),
                            Colors.lightBlueAccent.withValues(alpha: 0.28),
                            Colors.yellowAccent.withValues(alpha: 0.25),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                // name plate
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Container(
                    padding: const EdgeInsets.fromLTRB(8, 22, 8, 8),
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.transparent, Color(0xE8050816)],
                      ),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          rarity.toUpperCase(),
                          style: const TextStyle(
                            fontSize: 8.5,
                            letterSpacing: 1.8,
                            color: CollectraColors.gold,
                          ),
                        ),
                        Text(
                          name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontFamily: 'CormorantGaramond',
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: CollectraColors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _celestialFill() => Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF0B1030), CollectraColors.purple],
          ),
        ),
        child: Center(
          child: Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [Colors.white, CollectraColors.purple, Colors.transparent],
                stops: const [0, 0.5, 1],
              ),
              boxShadow: const [
                BoxShadow(color: CollectraColors.purple, blurRadius: 16),
              ],
            ),
          ),
        ),
      );
}

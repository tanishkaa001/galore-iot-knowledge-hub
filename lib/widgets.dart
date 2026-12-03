import 'package:flutter/material.dart';
import 'models.dart';
import 'theme.dart';

/// Raw product photo (falls back to an icon if the file is missing).
class ProductImage extends StatelessWidget {
  final Product p;
  final double size;
  const ProductImage(this.p, {super.key, this.size = 120});

  @override
  Widget build(BuildContext context) {
    final c = catOf(p.cat).color;
    return SizedBox(
      width: size,
      height: size,
      child: Image.asset(
        p.image,
        fit: BoxFit.contain,
        filterQuality: FilterQuality.high,
        errorBuilder: (_, _, _) => Center(
          child: Icon(p.icon, size: size * 0.45, color: c.withValues(alpha: 0.55)),
        ),
      ),
    );
  }
}

/// Fixed-size white tile so every product photo looks identical in size.
class ImageTile extends StatelessWidget {
  final Product p;
  final double size;
  final double radius;
  const ImageTile(this.p, {super.key, this.size = 120, this.radius = 16});

  @override
  Widget build(BuildContext context) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(radius),
          border: Border.all(color: C.line),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(radius - 1),
          child: Padding(
            padding: EdgeInsets.all(size * 0.06),
            child: ProductImage(p, size: size * 0.88),
          ),
        ),
      );
}

class Pill extends StatelessWidget {
  final String text;
  final Color color;
  final bool solid;
  const Pill(this.text, this.color, {super.key, this.solid = false});

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: solid ? color : color.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(text, style: ts(11.5, FontWeight.w800, solid ? Colors.white : color)),
      );
}

/// Fixed-height featured card (all cards identical in size).
class MiniCard extends StatelessWidget {
  final Product p;
  final VoidCallback onTap;
  const MiniCard(this.p, {super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final c = catOf(p.cat);
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: onTap,
      child: Container(
        height: 290,
        padding: const EdgeInsets.all(16),
        decoration: cardBox(r: 20),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: C.line),
              ),
              padding: const EdgeInsets.all(8),
              child: Image.asset(p.image,
                  fit: BoxFit.contain,
                  filterQuality: FilterQuality.high,
                  errorBuilder: (_, _, _) =>
                      Icon(p.icon, size: 48, color: c.color.withValues(alpha: 0.5))),
            ),
          ),
          const SizedBox(height: 12),
          Row(children: [
            Pill(p.code, c.color),
            const Spacer(),
            Icon(Icons.arrow_forward_rounded, size: 18, color: c.color),
          ]),
          const SizedBox(height: 8),
          SizedBox(
            height: 38,
            child: Text(p.name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: ts(13.5, FontWeight.w900, C.ink, height: 1.35)),
          ),
        ]),
      ),
    );
  }
}

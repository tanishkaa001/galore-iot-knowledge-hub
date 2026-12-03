import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import 'models.dart';
import 'products_data.dart';
import 'responsive.dart';
import 'theme.dart';
import 'usecases_page.dart';
import 'widgets.dart';

class HomePage extends StatelessWidget {
  final void Function(Product) onOpen;
  final void Function(int) onGo;
  final void Function(String) onCategory;
  const HomePage(
      {super.key,
        required this.onOpen,
        required this.onGo,
        required this.onCategory});

  Widget _stat(IconData icon, String value, String label, Color color, double width) =>
      Container(
        width: width,
        height: 88,
        padding: const EdgeInsets.symmetric(horizontal: 18),
        decoration: cardBox(),
        child: Row(children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(14)),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(value, style: ts(24, FontWeight.w900, C.ink)),
                  Text(label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: ts(12.5, FontWeight.w600, C.muted)),
                ]),
          ),
        ]),
      );

  Widget _heroImage(String code, double size, {double angle = 0}) => Transform.rotate(
    angle: angle,
    child: Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: const [
          BoxShadow(color: Colors.black38, blurRadius: 24, offset: Offset(0, 12))
        ],
      ),
      padding: const EdgeInsets.all(12),
      child: ProductImage(byCode(code), size: size - 24),
    ),
  );

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, box) {
      final w = box.maxWidth;
      final narrow = w < 600;
      final heroWide = w >= 860;
      final pad = narrow ? 16.0 : 28.0;
      final inner = w - pad * 2;

      final statCols = colsFor(inner, 200, 14, max: 4);
      final statW = itemWidth(inner, statCols, 14);
      final catCols = colsFor(inner, 170, 16, max: 5);
      final catW = itemWidth(inner, catCols, 16);

      final heroText = Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('INDUSTRIAL IOT AND INDOOR POSITIONING',
            style: ts(12.5, FontWeight.w800, C.cyan, ls: 2)),
        const SizedBox(height: 12),
        Text('Know what is where,\nand what is happening.',
            style: ts(narrow ? 28 : 38, FontWeight.w900, Colors.white, height: 1.15)),
        const SizedBox(height: 14),
        Text(
            'Bluetooth tags, beacons, sensors and gateways, with the real-world situations where each one earns its place.',
            style: ts(narrow ? 14.5 : 16, FontWeight.w500, const Color(0xFFCBD5E1),
                height: 1.5)),
        const SizedBox(height: 24),
        Wrap(spacing: 12, runSpacing: 12, children: [
          FilledButton.icon(
            style: FilledButton.styleFrom(
                backgroundColor: C.amber,
                padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16)),
            onPressed: () => onGo(1),
            icon: const Icon(Icons.inventory_2_rounded),
            label: Text('Browse products', style: ts(15, FontWeight.w800, Colors.white)),
          ),
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
                foregroundColor: Colors.white,
                side: const BorderSide(color: Colors.white54),
                padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16)),
            onPressed: () => onGo(2),
            icon: const Icon(Icons.apartment_rounded),
            label: Text('See use cases', style: ts(15, FontWeight.w800, Colors.white)),
          ),
        ]),
      ]);

      return ListView(padding: EdgeInsets.all(pad), children: [
        Container(
          padding: EdgeInsets.symmetric(
              horizontal: narrow ? 22 : 40, vertical: narrow ? 26 : 36),
          decoration: BoxDecoration(
              gradient: brandGradient,
              borderRadius: BorderRadius.circular(narrow ? 22 : 28)),
          child: heroWide
              ? Row(children: [
            Expanded(flex: 5, child: heroText),
            const SizedBox(width: 24),
            Expanded(
              flex: 4,
              child: SizedBox(
                height: 230,
                child: Stack(alignment: Alignment.center, children: [
                  Positioned(
                      left: 0, top: 10, child: _heroImage('GW3', 150, angle: -0.08)),
                  Positioned(
                      right: 0, top: 0, child: _heroImage('H2A', 150, angle: 0.07)),
                  Positioned(
                      left: 120,
                      bottom: 0,
                      child: _heroImage('M1P', 130, angle: 0.02)),
                ]),
              ),
            ),
          ])
              : heroText,
        ),
        const SizedBox(height: 22),
        Wrap(spacing: 14, runSpacing: 14, children: [
          _stat(Icons.inventory_2_rounded, '${products.length}', 'Products', C.blue, statW),
          _stat(Icons.category_rounded, '${cats.length}', 'Categories',
              const Color(0xFF7C3AED), statW),
          _stat(Icons.apartment_rounded, '${useCases.length}', 'Use cases', C.green, statW),
          _stat(Icons.router_rounded,
              '${products.where((p) => p.cat == 'gateways').length}', 'Gateways',
              const Color(0xFFB45309), statW),
        ]),
        const SizedBox(height: 28),
        _ProductCarousel(
          items: products,
          cardWidth: narrow ? 220 : 260,
          onOpen: onOpen,
        ),
        const SizedBox(height: 28),
        Text('Product categories', style: ts(21, FontWeight.w900, C.ink)),
        const SizedBox(height: 14),
        Wrap(spacing: 16, runSpacing: 16, children: [
          for (final cat in cats)
            SizedBox(
              width: catW,
              child: InkWell(
                borderRadius: BorderRadius.circular(20),
                onTap: () => onCategory(cat.id),
                child: Container(
                  height: 150,
                  padding: const EdgeInsets.all(18),
                  decoration: cardBox(r: 20),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Container(
                      width: 46,
                      height: 46,
                      decoration: BoxDecoration(
                          color: cat.color.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(14)),
                      child: Icon(cat.icon, color: cat.color, size: 24),
                    ),
                    const Spacer(),
                    Text(cat.label,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: ts(14.5, FontWeight.w900, C.ink, height: 1.25)),
                    const SizedBox(height: 4),
                    Text('${products.where((p) => p.cat == cat.id).length} products',
                        style: ts(12.5, FontWeight.w600, C.muted)),
                  ]),
                ),
              ),
            ),
        ]),
      ]);
    });
  }
}


/// Horizontal strip of every product: swipe, drag with the mouse, use the
/// mouse wheel with Shift, or press the arrow buttons.
class _ProductCarousel extends StatefulWidget {
  final List<Product> items;
  final double cardWidth;
  final void Function(Product) onOpen;
  const _ProductCarousel(
      {required this.items, required this.cardWidth, required this.onOpen});

  @override
  State<_ProductCarousel> createState() => _ProductCarouselState();
}

class _ProductCarouselState extends State<_ProductCarousel> {
  static const _gap = 16.0;
  final _c = ScrollController();

  @override
  void initState() {
    super.initState();
    _c.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  bool get _canLeft => _c.hasClients && _c.offset > 4;
  bool get _canRight =>
      !_c.hasClients || _c.offset < _c.position.maxScrollExtent - 4;

  void _move(int dir) {
    if (!_c.hasClients) return;
    final step = (widget.cardWidth + _gap) * 2;
    final target = (_c.offset + dir * step)
        .clamp(0.0, _c.position.maxScrollExtent)
        .toDouble();
    _c.animateTo(target,
        duration: const Duration(milliseconds: 320), curve: Curves.easeOutCubic);
  }

  Widget _arrow(IconData icon, bool enabled, VoidCallback onTap) => Padding(
    padding: const EdgeInsets.only(left: 8),
    child: Material(
      color: enabled ? C.navy : C.line,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: enabled ? onTap : null,
        child: SizedBox(
          width: 38,
          height: 38,
          child: Icon(icon, size: 22, color: enabled ? Colors.white : C.muted),
        ),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [
        Expanded(
          child: Text('Featured products (${widget.items.length})',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: ts(21, FontWeight.w900, C.ink)),
        ),
        _arrow(Icons.chevron_left_rounded, _canLeft, () => _move(-1)),
        _arrow(Icons.chevron_right_rounded, _canRight, () => _move(1)),
      ]),
      const SizedBox(height: 14),
      SizedBox(
        height: 290,
        child: ScrollConfiguration(
          // Allow dragging with the mouse and trackpad on Windows.
          behavior: ScrollConfiguration.of(context).copyWith(
            scrollbars: false,
            dragDevices: {
              PointerDeviceKind.touch,
              PointerDeviceKind.mouse,
              PointerDeviceKind.trackpad,
              PointerDeviceKind.stylus,
            },
          ),
          child: ListView.separated(
            controller: _c,
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            itemCount: widget.items.length,
            separatorBuilder: (_, _) => const SizedBox(width: _gap),
            itemBuilder: (_, i) => SizedBox(
              width: widget.cardWidth,
              child: MiniCard(widget.items[i],
                  onTap: () => widget.onOpen(widget.items[i])),
            ),
          ),
        ),
      ),
    ]);
  }
}
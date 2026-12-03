import 'package:flutter/material.dart';
import 'products_data.dart';
import 'detail_page.dart';
import 'home_page.dart';
import 'models.dart';
import 'products_page.dart';
import 'theme.dart';
import 'usecases_page.dart';

void main() => runApp(const CatalogApp());

class CatalogApp extends StatelessWidget {
  const CatalogApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'IoT Galore Systems Hub',
    debugShowCheckedModeBanner: false,
    theme: buildTheme(),
    home: const Shell(),
  );
}

class Shell extends StatefulWidget {
  const Shell({super.key});
  @override
  State<Shell> createState() => _ShellState();
}

class _ShellState extends State<Shell> {
  int _i = 0;
  Product? _open;
  String? _cat; // category chosen on the dashboard (null = all)

  static const _items = [
    (Icons.dashboard_rounded, 'Dashboard', 'Overview of the IoT product range'),
    (Icons.inventory_2_rounded, 'Products', 'Tags, beacons, sensors and gateways'),
    (Icons.apartment_rounded, 'Use Cases', 'Where each product is used in the real world'),
  ];

  void _go(int i) => setState(() {
    _i = i;
    _open = null;
    _cat = null;
  });

  void _goCategory(String id) => setState(() {
    _i = 1;
    _open = null;
    _cat = id;
  });

  void _openProduct(Product p) => setState(() => _open = p);

  /// Galore mark on a white tile (the mark is dark blue, so it needs a
  /// light background to be visible on the navy sidebar).
  Widget _logo(double size) => Container(
    width: size,
    height: size,
    padding: EdgeInsets.all(size * 0.14),
    decoration: BoxDecoration(
        color: Colors.white, borderRadius: BorderRadius.circular(13)),
    child: Image.asset(
      'assets/products/galore_mark.png',
      fit: BoxFit.contain,
      filterQuality: FilterQuality.high,
      errorBuilder: (_, _, _) =>
      const Icon(Icons.sensors, color: C.blue),
    ),
  );

  Widget _navItem(int k, bool compact) {
    final sel = _i == k;
    final icon = Icon(_items[k].$1,
        color: sel ? C.cyan : Colors.white60, size: 22);
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Tooltip(
        message: compact ? _items[k].$2 : '',
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () => _go(k),
          child: Container(
            padding: EdgeInsets.symmetric(
                horizontal: compact ? 0 : 14, vertical: 13),
            decoration: BoxDecoration(
              color: sel ? C.blue.withValues(alpha: 0.28) : Colors.transparent,
              borderRadius: BorderRadius.circular(12),
              border: Border(
                  left: BorderSide(
                      color: sel ? C.cyan : Colors.transparent, width: 3)),
            ),
            child: compact
                ? Center(child: icon)
                : Row(children: [
              icon,
              const SizedBox(width: 12),
              Expanded(
                child: Text(_items[k].$2,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: ts(14.5, FontWeight.w700,
                        sel ? Colors.white : Colors.white70)),
              ),
            ]),
          ),
        ),
      ),
    );
  }

  Widget _sidebar(bool compact) => AnimatedContainer(
    duration: const Duration(milliseconds: 180),
    width: compact ? 76 : 240,
    color: C.side,
    padding: EdgeInsets.fromLTRB(compact ? 10 : 14, 26, compact ? 10 : 14, 18),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      compact
          ? Center(child: _logo(46))
          : Row(children: [
        _logo(48),
        const SizedBox(width: 10),
        Expanded(
          child: Text('IoT Galore\nSystems Hub',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: ts(15.5, FontWeight.w900, Colors.white, height: 1.15)),
        ),
      ]),
      const SizedBox(height: 30),
      for (var k = 0; k < _items.length; k++) _navItem(k, compact),
      const Spacer(),
      if (!compact)
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.07),
              borderRadius: BorderRadius.circular(14)),
          child: Text('${products.length} products\n${cats.length} categories',
              style: ts(12.5, FontWeight.w700, Colors.white70, height: 1.5)),
        ),
    ]),
  );

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final mobile = width < 700; // phone-like: bottom navigation bar
    final compact = width < 1000; // tablet-like: icon-only rail
    final pages = <Widget>[
      HomePage(onOpen: _openProduct, onGo: _go, onCategory: _goCategory),
      ProductsPage(
          key: ValueKey('products-$_cat'), initialCat: _cat, onOpen: _openProduct),
      UseCasesPage(onOpen: _openProduct),
    ];
    final title = _open?.name ?? _items[_i].$2;
    final sub = _open == null ? _items[_i].$3 : catOf(_open!.cat).label;

    return Scaffold(
      body: Row(children: [
        if (!mobile) _sidebar(compact),
        Expanded(
          child: Column(children: [
            Container(
              height: 70,
              padding: EdgeInsets.symmetric(horizontal: compact ? 16 : 28),
              decoration: const BoxDecoration(
                  color: Colors.white,
                  border: Border(bottom: BorderSide(color: C.line))),
              child: Row(children: [
                if (mobile) ...[_logo(38), const SizedBox(width: 12)],
                Expanded(
                  child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: ts(20, FontWeight.w900, C.ink)),
                        Text(sub,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: ts(12.5, FontWeight.w600, C.muted)),
                      ]),
                ),
              ]),
            ),
            Expanded(
              child: _open != null
                  ? ProductDetail(
                  key: ValueKey(_open!.code),
                  p: _open!,
                  onBack: () => setState(() => _open = null),
                  onOpen: _openProduct)
                  : pages[_i],
            ),
          ]),
        ),
      ]),
      bottomNavigationBar: mobile
          ? NavigationBar(
        selectedIndex: _i,
        onDestinationSelected: _go,
        destinations: [
          for (final it in _items)
            NavigationDestination(icon: Icon(it.$1), label: it.$2),
        ],
      )
          : null,
    );
  }
}
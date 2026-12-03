import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'models.dart';
import 'products_data.dart';
import 'responsive.dart';
import 'theme.dart';
import 'widgets.dart';

class ProductsPage extends StatefulWidget {
  final void Function(Product) onOpen;
  final String? initialCat;
  const ProductsPage({super.key, required this.onOpen, this.initialCat});
  @override
  State<ProductsPage> createState() => _ProductsPageState();
}

class _ProductsPageState extends State<ProductsPage> {
  late String? _cat = widget.initialCat;
  String _q = '';
  final _ctrl = TextEditingController();

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final q = _q.toLowerCase();
    final list = products.where((p) {
      final okCat = _cat == null || p.cat == _cat;
      final okQ = q.isEmpty ||
          p.name.toLowerCase().contains(q) ||
          p.code.toLowerCase().contains(q) ||
          p.tagline.toLowerCase().contains(q) ||
          p.uses.any((u) => u.toLowerCase().contains(q));
      return okCat && okQ;
    }).toList();

    return LayoutBuilder(builder: (context, box) {
      final pad = box.maxWidth < 620 ? 16.0 : 24.0;
      final inner = box.maxWidth - pad * 2;
      final filterInner = math.max(120.0, inner - 32);
      final searchW = math.min(320.0, filterInner);
      final dropW = math.min(260.0, filterInner);

      // Same idea as CSS grid: as many columns as fit, cards share the width.
      final cols = colsFor(inner, 360, 18);
      final cardW = itemWidth(inner, cols, 18);
      final cardH = cardW < 420 ? 330.0 : 250.0;

      return Padding(
        padding: EdgeInsets.all(pad),
        child: Column(children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: cardBox(),
            child: Wrap(
              spacing: 12,
              runSpacing: 12,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                SizedBox(
                  width: searchW,
                  child: TextField(
                    controller: _ctrl,
                    onChanged: (v) => setState(() => _q = v),
                    decoration: InputDecoration(
                      isDense: true,
                      hintText: 'Search name, code or use',
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(color: C.line)),
                    ),
                  ),
                ),
                Container(
                  width: dropW,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                      border: Border.all(color: C.line),
                      borderRadius: BorderRadius.circular(12)),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String?>(
                      isExpanded: true,
                      value: _cat,
                      items: [
                        const DropdownMenuItem<String?>(
                            value: null,
                            child: Text('All categories',
                                overflow: TextOverflow.ellipsis)),
                        for (final c in cats)
                          DropdownMenuItem<String?>(
                              value: c.id,
                              child: Text(c.label, overflow: TextOverflow.ellipsis)),
                      ],
                      onChanged: (v) => setState(() => _cat = v),
                    ),
                  ),
                ),
                OutlinedButton.icon(
                  onPressed: () => setState(() {
                    _cat = null;
                    _q = '';
                    _ctrl.clear();
                  }),
                  icon: const Icon(Icons.refresh_rounded, size: 18),
                  label: const Text('Reset'),
                ),
                Text('${list.length} products',
                    style: ts(13.5, FontWeight.w800, C.muted)),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Expanded(
            child: list.isEmpty
                ? Center(
                child: Text('No products match your search.',
                    style: ts(15, FontWeight.w600, C.muted)))
                : GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: cols,
                  mainAxisExtent: cardH,
                  crossAxisSpacing: 18,
                  mainAxisSpacing: 18),
              itemCount: list.length,
              itemBuilder: (_, i) =>
                  _ProductCard(list[i], () => widget.onOpen(list[i])),
            ),
          ),
        ]),
      );
    });
  }
}

class _ProductCard extends StatelessWidget {
  final Product p;
  final VoidCallback onTap;
  const _ProductCard(this.p, this.onTap);

  Widget _row(String label, String value) => Padding(
    padding: const EdgeInsets.only(bottom: 4),
    child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      SizedBox(width: 72, child: Text(label, style: ts(12, FontWeight.w600, C.muted))),
      Expanded(
        child: Text(value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: ts(12, FontWeight.w800, C.ink)),
      ),
    ]),
  );

  @override
  Widget build(BuildContext context) {
    final c = catOf(p.cat);
    return LayoutBuilder(builder: (context, box) {
      final small = box.maxWidth < 420; // stacked layout on narrow cards

      Widget name(int lines) => Text(p.name,
          maxLines: lines,
          overflow: TextOverflow.ellipsis,
          style: ts(14.5, FontWeight.w900, C.ink, height: 1.25));

      final pills = Wrap(spacing: 6, runSpacing: 6, children: [
        Pill(p.code, C.navy, solid: true),
        for (final b in p.badges.take(2)) Pill(b, c.color),
      ]);

      final rows = Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        _row('Category', c.label),
        _row('Key feature', p.highlights.isEmpty ? '-' : p.highlights.first),
        _row('Used in', p.uses.take(2).join(', ')),
      ]);

      final button = FilledButton.icon(
        style: FilledButton.styleFrom(
            backgroundColor: C.blue,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10)),
        onPressed: onTap,
        icon: const Icon(Icons.info_outline_rounded, size: 16),
        label: Text('View details', style: ts(12.5, FontWeight.w800, Colors.white)),
      );

      return InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.all(small ? 14 : 18),
          decoration: cardBox(r: 20),
          child: small
              ? Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              ImageTile(p, size: 72, radius: 12),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [name(3), const SizedBox(height: 6), pills]),
              ),
            ]),
            const SizedBox(height: 10),
            rows,
            const Spacer(),
            SizedBox(width: double.infinity, child: button),
          ])
              : Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                SizedBox(height: 38, child: name(2)),
                const SizedBox(height: 8),
                pills,
                const SizedBox(height: 10),
                rows,
                const Spacer(),
                button,
              ]),
            ),
            const SizedBox(width: 14),
            ImageTile(p, size: 130),
          ]),
        ),
      );
    });
  }
}
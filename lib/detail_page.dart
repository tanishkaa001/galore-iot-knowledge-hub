import 'package:flutter/material.dart';

import 'models.dart';
import 'theme.dart';
import 'widgets.dart';
import 'products_data.dart';
import 'realworld_data.dart';

class ProductDetail extends StatelessWidget {
  final Product p;
  final VoidCallback onBack;
  final void Function(Product) onOpen;
  const ProductDetail(
      {super.key, required this.p, required this.onBack, required this.onOpen});

  Widget _section(String title, IconData icon, Color color, Widget child,
      {bool narrow = false}) =>
      Container(
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 16),
        padding: EdgeInsets.all(narrow ? 16 : 22),
        decoration: cardBox(),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10)),
              child: Icon(icon, size: 19, color: color),
            ),
            const SizedBox(width: 10),
            // Expanded: the title can never push the row past its card.
            Expanded(
              child: Text(title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: ts(16, FontWeight.w900, C.ink)),
            ),
          ]),
          const SizedBox(height: 14),
          child,
        ]),
      );

  /// Intro paragraph + numbered industry applications.
  Widget _realWorld(RealWorld rw, Color color, bool narrow) =>
      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(rw.intro, style: ts(14.5, FontWeight.w500, C.ink, height: 1.6)),
        const SizedBox(height: 18),
        Text('${rw.cases.length} real-world industry applications',
            style: ts(13, FontWeight.w800, C.muted)),
        const SizedBox(height: 10),
        for (var i = 0; i < rw.cases.length; i++)
          _case(i + 1, rw.cases[i], color, narrow),
      ]);

  Widget _case(int n, RwCase k, Color color, bool narrow) => Container(
    width: double.infinity,
    margin: const EdgeInsets.only(bottom: 14),
    padding: EdgeInsets.all(narrow ? 14 : 18),
    decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: C.line)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
              color: color, borderRadius: BorderRadius.circular(11)),
          child: Icon(k.icon, color: Colors.white, size: 20),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text('$n. ${k.industry} – ${k.title}',
              style: ts(15, FontWeight.w900, C.ink, height: 1.25)),
        ),
      ]),
      const SizedBox(height: 12),
      for (final pt in k.points)
        Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Padding(
              padding: const EdgeInsets.only(top: 7),
              child: Container(
                width: 6,
                height: 6,
                decoration: BoxDecoration(color: color, shape: BoxShape.circle),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
                child: Text(pt, style: ts(14, FontWeight.w500, C.ink, height: 1.5))),
          ]),
        ),
      const SizedBox(height: 6),
      Container(
        width: double.infinity,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
            color: color.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(12),
            border: Border(left: BorderSide(color: color, width: 4))),
        child: Text.rich(TextSpan(children: [
          TextSpan(
              text: 'Example: ',
              style: ts(13.5, FontWeight.w900, color, height: 1.5)),
          TextSpan(
              text: k.example,
              style: ts(13.5, FontWeight.w600, C.ink, height: 1.5)),
        ])),
      ),
    ]),
  );

  @override
  Widget build(BuildContext context) {
    final c = catOf(p.cat);
    final rw = realWorldFor(p.code);
    final related =
    products.where((x) => x.cat == p.cat && x.code != p.code).take(4).toList();

    return LayoutBuilder(builder: (context, box) {
      final w = box.maxWidth;
      final wide = w >= 900; // two columns only when there is room
      final narrow = w < 620; // phone-like width
      final pad = narrow ? 16.0 : 28.0;

      final heroText = Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(c.label.toUpperCase(),
            style: ts(12, FontWeight.w800, Colors.white70, ls: 1.6)),
        const SizedBox(height: 8),
        Text(p.name,
            style: ts(narrow ? 24 : 30, FontWeight.w900, Colors.white, height: 1.15)),
        const SizedBox(height: 8),
        Text(p.tagline, style: ts(narrow ? 14 : 16, FontWeight.w600, Colors.white70)),
        const SizedBox(height: 16),
        Wrap(spacing: 8, runSpacing: 8, children: [
          Pill(p.code, Colors.white24, solid: true),
          for (final b in p.badges)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(20)),
              child: Text(b, style: ts(11.5, FontWeight.w800, Colors.white)),
            ),
        ]),
      ]);

      final heroImage = Container(
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            boxShadow: const [
              BoxShadow(color: Colors.black26, blurRadius: 20, offset: Offset(0, 10))
            ]),
        child: ImageTile(p, size: narrow ? 160 : 220, radius: 22),
      );

      final mainCol = Column(children: [
        _section('Overview', Icons.info_outline_rounded, c.color,
            Text(p.overview, style: ts(15, FontWeight.w500, C.ink, height: 1.6)),
            narrow: narrow),
        _section(
          'Key features',
          Icons.verified_rounded,
          c.color,
          Column(children: [
            for (final h in p.highlights)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Icon(Icons.check_circle_rounded, size: 20, color: c.color),
                  const SizedBox(width: 10),
                  Expanded(
                      child: Text(h,
                          style: ts(14.5, FontWeight.w600, C.ink, height: 1.4))),
                ]),
              ),
          ]),
          narrow: narrow,
        ),
        _section(
          'Real-world use cases',
          Icons.public_rounded,
          c.color,
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            if (rw != null) _realWorld(rw, c.color, narrow) else Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                  color: c.color.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(14),
                  border: Border(left: BorderSide(color: c.color, width: 4))),
              child: Text(p.scenario,
                  style: ts(14.5, FontWeight.w500, C.ink, height: 1.6)),
            ),
            const SizedBox(height: 16),
            Text('Typical places', style: ts(13, FontWeight.w800, C.muted)),
            const SizedBox(height: 8),
            Wrap(spacing: 8, runSpacing: 8, children: [
              for (final u in p.uses) Pill(u, c.color),
            ]),
          ]),
          narrow: narrow,
        ),
      ]);

      final sideCol = Column(children: [
        _section(
          'Specifications',
          Icons.fact_check_rounded,
          c.color,
          Column(children: [
            for (final e in p.specs.entries)
              Container(
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: const BoxDecoration(
                    border: Border(bottom: BorderSide(color: C.line))),
                child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  SizedBox(
                      width: narrow ? 92 : 110,
                      child: Text(e.key, style: ts(13, FontWeight.w600, C.muted))),
                  Expanded(child: Text(e.value, style: ts(13, FontWeight.w800, C.ink))),
                ]),
              ),
          ]),
          narrow: narrow,
        ),
        if (related.isNotEmpty)
          _section(
            'Related products',
            Icons.link_rounded,
            c.color,
            Column(children: [
              for (final r in related)
                InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () => onOpen(r),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Row(children: [
                      ImageTile(r, size: 52, radius: 12),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(r.name,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: ts(13, FontWeight.w800, C.ink)),
                      ),
                      const Icon(Icons.chevron_right_rounded, color: C.muted),
                    ]),
                  ),
                ),
            ]),
            narrow: narrow,
          ),
      ]);

      return ListView(padding: EdgeInsets.all(pad), children: [
        Align(
          alignment: Alignment.centerLeft,
          child: TextButton.icon(
            onPressed: onBack,
            icon: const Icon(Icons.arrow_back_rounded),
            label: const Text('Back'),
          ),
        ),
        const SizedBox(height: 6),
        Container(
          padding: EdgeInsets.all(narrow ? 20 : 30),
          decoration: BoxDecoration(
            gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [c.color, shade(c.color, 0.16)]),
            borderRadius: BorderRadius.circular(narrow ? 20 : 26),
          ),
          child: narrow
              ? Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            heroText,
            const SizedBox(height: 20),
            Center(child: heroImage),
          ])
              : Row(children: [
            Expanded(child: heroText),
            const SizedBox(width: 24),
            heroImage,
          ]),
        ),
        const SizedBox(height: 20),
        if (wide)
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Expanded(flex: 3, child: mainCol),
            const SizedBox(width: 18),
            Expanded(flex: 2, child: sideCol),
          ])
        else
          Column(children: [mainCol, sideCol]),
      ]);
    });
  }
}
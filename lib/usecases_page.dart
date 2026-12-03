import 'package:flutter/material.dart';

import 'models.dart';
import 'products_data.dart';
import 'theme.dart';
import 'widgets.dart';

class UseCase {
  final String industry, title, problem, solution, image;
  final IconData icon;
  final Color color;
  final List<String> outcomes, codes;
  const UseCase(this.industry, this.title, this.icon, this.color, this.problem,
      this.solution, this.outcomes, this.codes, this.image);
}

const useCases = <UseCase>[
  UseCase(
    'Warehouse and logistics', 'Find any pallet, tool or cart in seconds',
    Icons.warehouse_rounded, Color(0xFF0369A1),
    'Pallets, trolleys and tools are moved all day. Staff lose time searching, and stock is recorded in the wrong place.',
    'Tags on the assets are heard by gateways across the building. The system shows each asset on a plan, and LED tags can light up for the final metres.',
    ['Less time spent searching', 'Accurate stock location', 'Fewer lost tools'],
    ['M4L', 'M1P', 'M2', 'GW1', 'GW3'],
    'assets/usecases/warehouse.jpg',
  ),
  UseCase(
    'Hospitals and care homes', 'Keep patients, staff and equipment visible',
    Icons.local_hospital_rounded, Color(0xFFB91C1C),
    'Staff work alone in corridors and wards, equipment goes missing, and help can take long to reach the right place.',
    'Staff wear panic buttons or smart badges. A press sends an alert with the location, and tagged equipment is found without a room-by-room search.',
    ['Faster response to emergencies', 'Equipment found quickly', 'Safer lone working'],
    ['B1', 'B2', 'W3', 'M4P', 'GW3'],
    'assets/usecases/hospital.jpg',
  ),
  UseCase(
    'Cold chain and pharma', 'Prove the temperature stayed in range',
    Icons.ac_unit_rounded, Color(0xFF7C3AED),
    'Vaccines, medicines and food must stay in a temperature band. One warm hour can ruin a whole shipment without anyone knowing.',
    'Loggers travel inside the shipment and record temperature. Fixed sensors watch stores and rooms and alert when readings drift.',
    ['Temperature history for every shipment', 'Early alerts in storage', 'Proof for audits'],
    ['S05T', 'H4', 'GW1', 'GW4'],
    'assets/usecases/coldchain.jpg',
  ),
  UseCase(
    'Smart buildings and offices', 'Use space based on real occupancy',
    Icons.business_rounded, Color(0xFF047857),
    'Meeting rooms are booked but empty, and washrooms get cleaned by timetable and not by use.',
    'Presence and distance sensors report whether a space is in use, and environment sensors track comfort. Gateways bring the data to one dashboard.',
    ['Better use of space', 'Cleaning when it is needed', 'Comfort monitoring'],
    ['PIR', 'TOF', 'H4', 'GW3'],
    'assets/usecases/office.jpg',
  ),
  UseCase(
    'Malls, airports and expos', 'Guide visitors indoors, where GPS does not work',
    Icons.explore_rounded, Color(0xFF0E7490),
    'GPS fails inside buildings, so visitors get lost and organisers do not know which stalls attract people.',
    'Beacons on ceilings and booths broadcast their ID. A phone app reads the signal strength to find the nearest one, show a map and open the right information.',
    ['Indoor wayfinding', 'Booth and zone detection', 'Visitor engagement'],
    ['H2', 'H2A', 'L03'],
    'assets/usecases/navigation.jpg',
  ),
  UseCase(
    'Factories and heavy industry', 'Track assets in harsh, hot or wet places',
    Icons.factory_rounded, Color(0xFFB45309),
    'Dust, heat, water and vibration destroy ordinary tags, and a large plant is hard to cover with cables and power.',
    'Rugged and heat-resistant tags are used with a mesh network that relays data between devices, and outdoor gateways connect the yard by cellular.',
    ['Reliable tracking in tough areas', 'Wide coverage without wiring', 'Temperature history of parts'],
    ['M3', 'M3mini', 'M5', 'L03', 'GW4'],
    'assets/usecases/factory.jpg',
  ),
];

class UseCasesPage extends StatelessWidget {
  final void Function(Product) onOpen;
  const UseCasesPage({super.key, required this.onOpen});

  // No Expanded here: the caller decides how the box is sized
  // (side by side on wide screens, stacked on narrow ones).
  Widget _col(String label, String text, Color color) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
        color: color.withValues(alpha: 0.07),
        borderRadius: BorderRadius.circular(14)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(label.toUpperCase(), style: ts(11.5, FontWeight.w900, color, ls: 1.4)),
      const SizedBox(height: 6),
      Text(text, style: ts(13.5, FontWeight.w500, C.ink, height: 1.55)),
    ]),
  );

  Widget _photo(UseCase u, bool wide) => ClipRRect(
    borderRadius: BorderRadius.circular(16),
    child: SizedBox(
      width: wide ? 400 : double.infinity,
      height: wide ? 220 : 190,
      child: Image.asset(
        u.image,
        fit: BoxFit.cover,
        filterQuality: FilterQuality.high,
        errorBuilder: (_, _, _) => Container(
          decoration: BoxDecoration(
              gradient: LinearGradient(colors: [u.color, shade(u.color, 0.14)])),
          child: Icon(u.icon, color: Colors.white54, size: 64),
        ),
      ),
    ),
  );

  Widget _head(UseCase u, bool wide) {
    final outcomes = Wrap(spacing: 8, runSpacing: 8, children: [
      for (final o in u.outcomes)
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
              color: u.color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(20)),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            Icon(Icons.check_circle_rounded, size: 15, color: u.color),
            const SizedBox(width: 5),
            Flexible(child: Text(o, style: ts(12, FontWeight.w800, u.color))),
          ]),
        ),
    ]);

    final body = Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
              gradient: LinearGradient(colors: [u.color, shade(u.color, 0.14)]),
              borderRadius: BorderRadius.circular(14)),
          child: Icon(u.icon, color: Colors.white, size: 26),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(u.industry.toUpperCase(),
              style: ts(11.5, FontWeight.w900, u.color, ls: 1.5)),
        ),
      ]),
      const SizedBox(height: 14),
      Text(u.title, style: ts(21, FontWeight.w900, C.ink, height: 1.25)),
      if (wide) const Spacer() else const SizedBox(height: 14),
      outcomes,
    ]);

    // Fixed height only when the photo sits beside the text.
    return wide ? SizedBox(height: 220, child: body) : body;
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, box) {
      final w = box.maxWidth;
      final wide = w >= 880; // photo beside the text
      final twoCol = w >= 700; // problem / solution side by side
      final pad = w < 600 ? 16.0 : 28.0;

      return ListView(padding: EdgeInsets.all(pad), children: [
        Text('Where these products are used', style: ts(24, FontWeight.w900, C.ink)),
        const SizedBox(height: 4),
        Text('Each scenario lists the problem, the solution and the products that fit.',
            style: ts(14, FontWeight.w500, C.muted)),
        const SizedBox(height: 18),
        for (final u in useCases)
          Container(
            margin: const EdgeInsets.only(bottom: 18),
            padding: EdgeInsets.all(w < 600 ? 16 : 22),
            decoration: cardBox(r: 22),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              if (wide)
                Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  _photo(u, true),
                  const SizedBox(width: 22),
                  Expanded(child: _head(u, true)),
                ])
              else ...[
                _photo(u, false),
                const SizedBox(height: 16),
                _head(u, false),
              ],
              const SizedBox(height: 16),
              if (twoCol)
                Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Expanded(child: _col('The problem', u.problem, C.red)),
                  const SizedBox(width: 14),
                  Expanded(child: _col('The solution', u.solution, C.green)),
                ])
              else ...[
                _col('The problem', u.problem, C.red),
                const SizedBox(height: 12),
                _col('The solution', u.solution, C.green),
              ],
              const SizedBox(height: 16),
              Text('Products used', style: ts(13, FontWeight.w800, C.muted)),
              const SizedBox(height: 8),
              Wrap(spacing: 10, runSpacing: 10, children: [
                for (final code in u.codes)
                  InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: () => onOpen(byCode(code)),
                    child: Container(
                      padding: const EdgeInsets.fromLTRB(6, 6, 14, 6),
                      decoration: BoxDecoration(
                          color: const Color(0xFFF8FAFC),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: C.line)),
                      child: Row(mainAxisSize: MainAxisSize.min, children: [
                        ImageTile(byCode(code), size: 44, radius: 10),
                        const SizedBox(width: 8),
                        Text(code, style: ts(13, FontWeight.w900, C.ink)),
                      ]),
                    ),
                  ),
              ]),
            ]),
          ),
      ]);
    });
  }
}
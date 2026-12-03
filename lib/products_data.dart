import 'package:flutter/material.dart';
import 'models.dart';

Product byCode(String c) => products.firstWhere((p) => p.code == c);

const products = <Product>[
  // ───────── Asset tags and beacons ─────────
  Product(
    code: 'M1', name: 'M1 Coin Beacon Tag', cat: 'tags', icon: Icons.circle_outlined,
    tagline: 'Coin Tag',
    overview:
    'A coin-sized Bluetooth Low Energy beacon tag. It broadcasts its identity so phones and gateways can see where an item is, and its built-in motion sensor reports when the item is moved.',
    scenario:
    'Stick it on a laptop, tool case or trolley. Gateways in the building pick up its signal, so staff can see where the item is and when it was last moved.',
    highlights: [
      'Coin-size body: φ26 mm and 5.4 g',
      'Replaceable battery',
      'Built-in motion sensor',
      'Flexible tracking mode',
    ],
    specs: {'Diameter': '26 mm', 'Weight': '5.4 g', 'Battery': 'Replaceable', 'Sensor': 'Motion sensor'},
    uses: ['Asset tracking', 'Retail items', 'Office equipment', 'Personal belongings'],
    badges: ['BLE', 'Motion sensor'],
  ),
  Product(
    code: 'M1P', name: 'M1P LED Tag', cat: 'tags', icon: Icons.lightbulb_outline,
    tagline: 'LED Tag',
    overview:
    'A coin-sized beacon tag with a prominent LED indicator. The LED lets a person find the exact item among many by making it light up.',
    scenario:
    'In a busy warehouse a picker needs one box out of hundreds. The system triggers the tag and its LED lights up, so the box is found in seconds.',
    highlights: [
      'Coin-size body: φ30 mm × 8 mm',
      'Replaceable battery',
      'Prominent LED indicator',
      'Built-in motion sensor',
    ],
    specs: {'Diameter': '30 mm', 'Thickness': '8 mm', 'Battery': 'Replaceable', 'Indicator': 'LED', 'Sensor': 'Motion sensor'},
    uses: ['Pick-to-light in warehouses', 'Tool finding', 'Key item location'],
    badges: ['BLE', 'LED'],
  ),
  Product(
    code: 'M2', name: 'M2 Asset Tracking Beacon + Wirepas Mesh', cat: 'tags', icon: Icons.hub_rounded,
    tagline: 'Rugged asset beacon with Wirepas Mesh',
    overview:
    'A rugged circular beacon with an internal silicone sealing ring and a replaceable coin cell battery. Mounting slots let it be fixed to equipment, and it supports Wirepas Mesh networking.',
    scenario:
    'Fixed to pallets, carts and machines across a large site. With Wirepas Mesh, devices relay data for each other, so coverage grows without wiring every corner.',
    highlights: [
      'Rugged circular housing',
      'Internal silicone sealing ring',
      'Replaceable coin cell battery',
      'Mounting slots for fixing to assets',
      'Wirepas Mesh support',
    ],
    specs: {'Housing': 'Rugged, circular', 'Sealing': 'Internal silicone ring', 'Battery': 'Replaceable coin cell', 'Network': 'Bluetooth LE + Wirepas Mesh'},
    uses: ['Industrial asset tracking', 'Large facilities', 'Equipment monitoring'],
    badges: ['BLE', 'Wirepas'],
  ),
  Product(
    code: 'M3', name: 'M3 Industrial Beacon + Wirepas Mesh', cat: 'tags', icon: Icons.precision_manufacturing_rounded,
    tagline: 'Heavy-duty industrial beacon',
    overview:
    'A heavy-duty octagonal beacon with reinforced mounting slots at both ends, designed for harsh warehouse and manufacturing environments. It supports Wirepas Mesh.',
    scenario:
    'Strapped to forklifts, containers and machine carts in a factory. The reinforced slots hold it firmly while it keeps reporting position through the mesh.',
    highlights: [
      'Octagonal heavy-duty housing',
      'Reinforced mounting slots at both ends',
      'Built for harsh warehouse and factory use',
      'Wirepas Mesh support',
    ],
    specs: {'Housing': 'Octagonal, heavy-duty', 'Mounting': 'Reinforced slots at both ends', 'Network': 'Bluetooth LE + Wirepas Mesh'},
    uses: ['Manufacturing floors', 'Forklifts and carts', 'Logistics yards'],
    badges: ['Industrial', 'Wirepas'],
  ),
  Product(
    code: 'M3mini', name: 'M3 mini Asset Tracking Tag', cat: 'tags', icon: Icons.inventory_2_outlined,
    tagline: 'Compact version of the M3',
    overview:
    'A more compact version of the M3 industrial tag. It is secured with six perimeter screws and has top and bottom tie-down slots.',
    scenario:
    'Where the M3 is too large, such as on smaller tools, crates or instrument cases, the M3 mini gives the same industrial style in a smaller body.',
    highlights: [
      'Compact version of the M3',
      'Six perimeter screws for a secure housing',
      'Top and bottom tie-down slots',
    ],
    specs: {'Housing': 'Compact industrial', 'Closure': 'Six perimeter screws', 'Mounting': 'Top and bottom tie-down slots'},
    uses: ['Tool tracking', 'Crates and cases', 'Equipment inventory'],
    badges: ['BLE', 'Compact'],
  ),
  Product(
    code: 'M4L', name: 'M4 Lite Tag', cat: 'tags', icon: Icons.local_offer_outlined,
    tagline: 'Slim, easy-to-deploy asset tag',
    overview:
    'A slim, rectangular white asset tag with rounded corners and a pull-tab insulator. Pull the tab and the tag starts, which makes deploying many tags quick.',
    scenario:
    'A logistics team tags hundreds of pallets in one shift: peel the tab, attach the tag and move on. No tools or configuration needed on the floor.',
    highlights: [
      'Slim rectangular body with rounded corners',
      'Pull-tab insulator for easy deployment',
      'Made for pallets and equipment',
    ],
    specs: {'Housing': 'Slim rectangular', 'Activation': 'Pull-tab insulator'},
    uses: ['Pallet tracking', 'Rental equipment', 'Bulk asset tagging'],
    badges: ['BLE', 'Easy deploy'],
  ),
  Product(
    code: 'M4P', name: 'M4P & M4PB Waterproof Tag', cat: 'tags', icon: Icons.water_drop_outlined,
    tagline: 'IP67 waterproof tags',
    overview:
    'Waterproof asset tags rated IP67, designed to withstand water exposure. The M4PB variant adds a button on the front housing.',
    scenario:
    'Tags on outdoor containers, wash-down equipment or cold-room trolleys keep working after rain and cleaning. The M4PB button lets a worker send a signal on demand.',
    highlights: [
      'IP67 waterproof rating',
      'Suited to wet and outdoor environments',
      'M4PB adds a front button',
    ],
    specs: {'Protection': 'IP67 (dust-tight, immersion-proof)', 'Variants': 'M4P, M4PB (with button)'},
    uses: ['Outdoor assets', 'Wash-down areas', 'Cold rooms'],
    badges: ['IP67', 'Waterproof'],
  ),
  Product(
    code: 'M5', name: 'M5 High-Temp Resistant Tag', cat: 'tags', icon: Icons.local_fire_department_outlined,
    tagline: 'Tag for high-temperature environments',
    overview:
    'A durable rectangular tag with top and bottom mounting tabs, engineered to withstand high temperatures. It logs temperature readings, up to 30,000 records, while also tracking location.',
    scenario:
    'Attached to parts moving through heat treatment or drying ovens. It keeps a temperature history for the batch and still shows where the batch is.',
    highlights: [
      'Engineered for high-temperature use',
      'Temperature sensor with up to 30,000 records',
      'Location tracking',
      'Top and bottom mounting tabs',
    ],
    specs: {'Temperature log': 'Up to 30,000 records', 'Housing': 'Durable rectangular', 'Mounting': 'Top and bottom tabs'},
    uses: ['Ovens and kilns', 'Foundries', 'Heat-treatment lines'],
    badges: ['High temp', 'Data logging'],
  ),
  Product(
    code: 'L02', name: 'L02 BLE Location Tag', cat: 'tags', icon: Icons.key_rounded,
    tagline: 'Location tag with screw and adhesive mounting',
    overview:
    'A circular BLE location tag that can be mounted with screws or with 3M adhesive backing. A twist-off cover gives quick access to swap the coin battery.',
    scenario:
    'Fixed to a wall, shelf or machine as a location marker, or carried as a tag. When the battery runs low, twist the cover and swap the cell in seconds.',
    highlights: [
      'Screw holes and 3M adhesive backing',
      'Twist-off cover for quick coin-battery swaps',
      'Circular, low-profile body',
    ],
    specs: {'Mounting': 'Screws or 3M adhesive', 'Battery': 'Coin cell, tool-free swap'},
    uses: ['Location markers', 'Personnel tags', 'Key and tool tracking'],
    badges: ['BLE', 'Easy battery swap'],
  ),

  // ───────── Personnel and safety ─────────
  Product(
    code: 'B1', name: 'B1 Bluetooth Panic Button', cat: 'people', icon: Icons.emergency_rounded,
    tagline: 'Personal safety beacon',
    overview:
    'A portable personal safety beacon with a prominent red emergency button and an attached lanyard for quick access.',
    scenario:
    'A hotel housekeeper or a lone worker presses the red button in an emergency. Nearby gateways receive the alert and show where the person is.',
    highlights: [
      'Prominent red emergency button',
      'Attached lanyard for quick access',
      'Portable, wearable form',
    ],
    specs: {'Trigger': 'Red emergency button', 'Carry': 'Lanyard'},
    uses: ['Lone-worker safety', 'Hotel and hospitality staff', 'Healthcare staff'],
    badges: ['SOS', 'Wearable'],
  ),
  Product(
    code: 'B2', name: 'B2 Smart Badge', cat: 'people', icon: Icons.badge_rounded,
    tagline: 'Card-style personnel badge with alert button',
    overview:
    'A card-style personnel badge with a red alert button, three vertical LED status indicators and a side loop for lanyards or clips.',
    scenario:
    'Staff wear it like an ID card. The LEDs show status at a glance, and the button lets them call for help while their position stays visible to the system.',
    highlights: [
      'Card-style badge',
      'Red alert button',
      'Three vertical LED status indicators',
      'Side loop for lanyards or clips',
    ],
    specs: {'Form': 'Card-style badge', 'Trigger': 'Red alert button', 'Indicators': '3 LEDs', 'Carry': 'Lanyard or clip'},
    uses: ['Staff location', 'Visitor tracking', 'Emergency call'],
    badges: ['Badge', 'SOS'],
  ),
  Product(
    code: 'W3', name: 'W3 Pro SmartGuard Wristband', cat: 'people', icon: Icons.watch_rounded,
    tagline: 'Wearable wristband for people safety',
    overview:
    'A wrist-worn Bluetooth device with a round module on a light strap, made for personnel safety and tracking where a badge or a lanyard is not practical.',
    scenario:
    'Care-home residents or workers in busy areas wear it on the wrist. It stays on hands-free, and staff can see where each person is.',
    highlights: [
      'Wrist-worn, hands-free',
      'Round module on a soft strap',
      'Made for personnel safety and tracking',
    ],
    specs: {'Form': 'Wristband'},
    uses: ['Care homes', 'Worker safety', 'Events and venues'],
    badges: ['Wearable', 'Safety'],
  ),

  // ───────── Navigation and location ─────────
  Product(
    code: 'H2', name: 'H2 Indoor Navigation Beacon', cat: 'nav', icon: Icons.navigation_rounded,
    tagline: 'Beacon for indoor navigation',
    overview:
    'A beacon for indoor positioning and turn-by-turn style navigation with a phone app. It has a compact circular ceiling or wall-mount form similar to the H2A.',
    scenario:
    'Installed along corridors and halls of a mall or hospital. A visitor opens the app, which uses the beacons around them to show a route to the destination.',
    highlights: [
      'Designed for Bluetooth indoor navigation',
      'Compact circular ceiling or wall mounting',
      'Works with phone apps',
    ],
    specs: {'Mounting': 'Ceiling or wall', 'Purpose': 'Indoor navigation'},
    uses: ['Malls', 'Hospitals', 'Airports', 'Warehouses'],
    badges: ['Navigation', 'BLE'],
  ),
  Product(
    code: 'H2A', name: 'H2A Location Beacon', cat: 'nav', icon: Icons.location_on_rounded,
    tagline: 'Round low-profile location beacon',
    overview:
    'A round, low-profile white beacon with a perforated face, designed for ceiling or wall mounting in indoor positioning systems.',
    scenario:
    'This is the beacon used in our Expo app. One H2A sits at each booth, and the visitor app picks the strongest signal to show which booth the visitor is standing at.',
    highlights: [
      'Round, low-profile body',
      'Perforated face',
      'Ceiling or wall mounting',
      'Made for indoor positioning systems',
    ],
    specs: {'Form': 'Round, low-profile', 'Mounting': 'Ceiling or wall'},
    uses: ['Booth and zone detection', 'Museum guides', 'Proximity marketing', 'Indoor positioning'],
    badges: ['Positioning', 'BLE'],
  ),
  Product(
    code: 'L03', name: 'L03 Navigation Anchor + Wirepas Mesh', cat: 'nav', icon: Icons.anchor_rounded,
    tagline: 'Positioning anchor for Wirepas Mesh',
    overview:
    'A rounded-square navigation anchor with a central button outlined by a blue LED ring, built for Wirepas Mesh positioning networks.',
    scenario:
    'Anchors installed across a large plant form a mesh and give a reference grid, so tags and people can be located over the whole site.',
    highlights: [
      'Rounded-square housing',
      'Central button with blue LED ring',
      'Built for Wirepas Mesh positioning networks',
    ],
    specs: {'Form': 'Rounded square', 'Indicator': 'Blue LED ring', 'Network': 'Wirepas Mesh'},
    uses: ['Large-area positioning', 'Factories', 'Logistics hubs'],
    badges: ['Anchor', 'Wirepas'],
  ),

  // ───────── Sensors ─────────
  Product(
    code: 'H4', name: 'H4 & H4 Pro Temperature & Humidity Sensor', cat: 'sensors', icon: Icons.thermostat_rounded,
    tagline: 'Temperature and humidity beacon',
    overview:
    'An oval sensor housing with vented side grilles for airflow, a glossy black face and a circular power button. It measures temperature and humidity and broadcasts them over Bluetooth.',
    scenario:
    'Placed in a server room, museum gallery or cold store. Readings reach the dashboard through a gateway, and an alert is raised when conditions drift out of range.',
    highlights: [
      'Measures temperature and humidity',
      'Vented side grilles for airflow',
      'Circular power button',
      'H4 and H4 Pro versions',
    ],
    specs: {'Measures': 'Temperature, humidity', 'Housing': 'Oval, vented grilles', 'Control': 'Power button'},
    uses: ['Cold chain', 'Server rooms', 'Museums and archives', 'Greenhouses'],
    badges: ['Temp', 'Humidity'],
  ),
  Product(
    code: 'PIR', name: 'PIR PRESENCE Beacon', cat: 'sensors', icon: Icons.motion_photos_on_rounded,
    tagline: 'Human presence detection',
    overview:
    'A compact white rectangular sensor with a multi-faceted domed Fresnel lens in the centre. It detects human motion and room occupancy.',
    scenario:
    'Fitted in meeting rooms and washrooms. The system learns which spaces are in use, so cleaning, lighting and booking can follow real occupancy.',
    highlights: [
      'Passive infrared (PIR) motion detection',
      'Multi-faceted domed Fresnel lens',
      'Detects human motion and room occupancy',
    ],
    specs: {'Detects': 'Human motion and occupancy', 'Lens': 'Domed Fresnel'},
    uses: ['Smart offices', 'Meeting rooms', 'Washroom monitoring'],
    badges: ['PIR', 'Occupancy'],
  ),
  Product(
    code: 'TOF', name: 'TOF Sensor Beacon', cat: 'sensors', icon: Icons.straighten_rounded,
    tagline: 'Time-of-flight distance sensing',
    overview:
    'A beacon with a time-of-flight (ToF) sensor. ToF measures distance by timing how long a light pulse takes to bounce back, so it can sense objects or levels without touching them.',
    scenario:
    'Mounted above a bin or a parking bay. It sees how far the surface or vehicle is, so the system knows if the bin is full or the bay is taken.',
    highlights: [
      'Time-of-flight distance sensing',
      'Contact-free measurement',
      'Reports over Bluetooth',
    ],
    specs: {'Sensing': 'Time of flight (light pulse)'},
    uses: ['Fill-level of bins', 'Parking bays', 'Door and object detection'],
    badges: ['ToF', 'Distance'],
  ),
  Product(
    code: 'S05T', name: 'S05T Temperature Logger', cat: 'sensors', icon: Icons.show_chart_rounded,
    tagline: 'Card-style temperature logger',
    overview:
    'A flat, card-style Bluetooth temperature logger printed with a QR code and device ID, used for cold chain and parcel monitoring.',
    scenario:
    'Slipped into a box of vaccines or food. The QR code identifies the logger on arrival, and its temperature history shows whether the cold chain held.',
    highlights: [
      'Flat card-style body',
      'QR code and device ID printed on the label',
      'Made for cold chain and parcel monitoring',
    ],
    specs: {'Form': 'Flat card', 'Label': 'QR code + device ID'},
    uses: ['Pharma and vaccine shipping', 'Food transport', 'Parcel monitoring'],
    badges: ['Logger', 'Cold chain'],
  ),

  // ───────── Gateways ─────────
  Product(
    code: 'GW1', name: 'MKGW1-BW Pro Indoor Bluetooth Gateway', cat: 'gateways', icon: Icons.wifi_tethering_rounded,
    tagline: 'Indoor gateway with dual antennas',
    overview:
    'A rounded-square indoor gateway with dual external antennas. It collects Bluetooth beacon data and sends it to the cloud over Wi-Fi or Ethernet.',
    scenario:
    'One gateway per room or zone hears every tag and sensor nearby and uploads their data, which is how an office or shop floor gets live visibility.',
    highlights: [
      'Dual external antennas',
      'Bridges Bluetooth beacon data to the cloud',
      'Uplink over Wi-Fi or Ethernet',
    ],
    specs: {'Antennas': 'Dual external', 'Uplink': 'Wi-Fi or Ethernet', 'Install': 'Indoor'},
    uses: ['Offices', 'Retail floors', 'Warehouses'],
    badges: ['Wi-Fi', 'Ethernet'],
  ),
  Product(
    code: 'GW3', name: 'MKGW3 Indoor PoE Gateway', cat: 'gateways', icon: Icons.cable_rounded,
    tagline: 'Indoor gateway powered by Ethernet',
    overview:
    'A sleek white indoor gateway with a single external antenna and Power over Ethernet (PoE) support, for simple ceiling or wall installation.',
    scenario:
    'One network cable carries both power and data, so installers can place gateways on ceilings without a nearby power socket.',
    highlights: [
      'Power over Ethernet (PoE)',
      'Single external antenna',
      'Simple ceiling or wall installation',
    ],
    specs: {'Power': 'PoE', 'Antenna': 'Single external', 'Install': 'Indoor, ceiling or wall'},
    uses: ['Fixed installations', 'Hospitals', 'Large offices'],
    badges: ['PoE', 'Indoor'],
  ),
  Product(
    code: 'GW4', name: 'MKGW4 Outdoor Cellular Gateway', cat: 'gateways', icon: Icons.cell_tower_rounded,
    tagline: 'Weatherproof gateway with cellular uplink',
    overview:
    'A weatherproof, ruggedized outdoor gateway with a high-gain black antenna and a sealed housing. It connects over a cellular network, so no Wi-Fi or cable is needed.',
    scenario:
    'Mounted on a pole at a container yard or a remote site. It hears tags across the yard and sends the data to the cloud over the mobile network.',
    highlights: [
      'Weatherproof, ruggedized housing',
      'High-gain external antenna',
      'Cellular connection',
    ],
    specs: {'Install': 'Outdoor', 'Uplink': 'Cellular', 'Antenna': 'High-gain external'},
    uses: ['Container yards', 'Construction sites', 'Remote sites'],
    badges: ['Outdoor', 'Cellular'],
  ),
];
import 'package:flutter/material.dart';

/// One industry application of a product.
class RwCase {
  final String industry, title, example;
  final IconData icon;
  final List<String> points;
  const RwCase(this.industry, this.title, this.icon, this.points, this.example);
}

/// Detailed real-world description of a product: intro + industry cases.
class RealWorld {
  final String intro;
  final List<RwCase> cases;
  const RealWorld(this.intro, this.cases);
}

RealWorld? realWorldFor(String code) => realWorld[code];

const Map<String, RealWorld> realWorld = {
  // ───────── Asset tags and beacons ─────────
  'M1': RealWorld(
    'The M1 Coin Beacon Tag is a coin-sized Bluetooth Low Energy (BLE) tag. It keeps broadcasting its identity, so a phone or a gateway nearby can tell which item it is attached to and roughly where it is. Its built-in motion sensor adds one more fact: whether the item is being moved right now.',
    [
      RwCase('Offices and IT', 'Laptop and equipment tracking', Icons.business_rounded, [
        'Stick an M1 on laptops, projectors and test devices.',
        'Place gateways at the office entrance and in store rooms.',
        'Record when a tagged device passes a gateway.',
        'Use the motion sensor to flag equipment moved after hours.',
      ], 'A projector is missing before a meeting. The dashboard shows it was last seen near the second-floor store room and moved ten minutes ago.'),
      RwCase('Retail', 'High-value item monitoring', Icons.storefront_rounded, [
        'Attach the tag to demo units or premium stock.',
        'Detect when a tagged item leaves its display zone.',
        'Get a motion alert when someone picks the item up.',
        'Review the last known zone during stock checks.',
      ], 'A demo tablet is lifted off the shelf. The store manager receives a motion alert and sees which zone it was in.'),
      RwCase('Workshops and tool rooms', 'Tool case tracking', Icons.construction_rounded, [
        'Tag tool cases and calibration kits.',
        'Show which room or bay a case was last detected in.',
        'Use motion data to see which kits are actually in use.',
        'Replace the battery when needed instead of throwing the tag away.',
      ], 'A technician needs a torque kit. The app shows it is in Bay 3 and has not moved since morning, so it is free to take.'),
      RwCase('Schools and colleges', 'Lab equipment control', Icons.school_rounded, [
        'Tag microscopes, meters and portable lab kits.',
        'Detect when equipment leaves the laboratory area.',
        'Keep a simple record of where each kit was last seen.',
        'Cut down on lost or misplaced equipment each semester.',
      ], 'A multimeter set leaves the electronics lab. The gateway at the door logs it, and the lab in-charge can see where it went.'),
      RwCase('Logistics', 'Trolley and cage tracking', Icons.local_shipping_rounded, [
        'Fix a tag on roll cages and trolleys.',
        'Detect which dock or aisle gateway hears each trolley.',
        'Use motion to separate idle trolleys from moving ones.',
        'Help staff find free trolleys faster.',
      ], 'During peak hours a supervisor filters the screen for idle trolleys and sends staff straight to the closest one.'),
    ],
  ),
  'M1P': RealWorld(
    'The M1P LED Tag is a coin-sized BLE tag with a bright LED and a motion sensor. The system can trigger the LED, so a person standing in the right aisle can spot the exact item among many that look the same.',
    [
      RwCase('Warehouses', 'Pick-to-light', Icons.warehouse_rounded, [
        'Attach an M1P to cartons, totes or bins.',
        'The system lights the LED on the item that must be picked.',
        'Pickers skip reading shelf labels one by one.',
        'Fewer wrong picks and shorter pick times.',
      ], 'An order needs one box out of three hundred. The picker walks to the aisle, sees the red LED and takes the right box.'),
      RwCase('Tool rooms', 'Find the exact tool', Icons.construction_rounded, [
        'Tag shared tools and instruments.',
        'Search the tool in the app and trigger its LED.',
        'Find tools hidden in drawers, racks or carts.',
        'Use motion data to see which tools are being used.',
      ], 'A maintenance team needs a specific crimping tool. They search for it, the LED blinks inside a cabinet, and the tool is found in seconds.'),
      RwCase('Hospitals', 'Equipment search', Icons.local_hospital_rounded, [
        'Tag portable equipment like infusion pumps or monitors.',
        'Locate the nearest zone through gateways.',
        'Switch the LED on for the last few metres.',
        'Save nursing time spent searching.',
      ], 'A nurse needs a free infusion pump. The app points to the storage room, and the LED shows which one on the shelf.'),
      RwCase('Libraries and archives', 'Locating items', Icons.museum_rounded, [
        'Attach tags to boxes, folders or special collections.',
        'Staff search by item name in the app.',
        'The LED shows the exact box on a crowded shelf.',
        'Reduce the time lost to mis-shelved items.',
      ], 'An archive box is filed on the wrong shelf. Staff trigger its LED and find it without opening other boxes.'),
      RwCase('Retail stockrooms', 'Fast replenishment', Icons.storefront_rounded, [
        'Tag fast-moving stock cartons.',
        'Trigger the LED when the shop floor needs a refill.',
        'Help new staff find stock with little training.',
        'Keep shelves filled during busy hours.',
      ], 'A shelf runs low. The system lights the LED on the correct carton, and a new staff member carries it out right away.'),
    ],
  ),
  'M2': RealWorld(
    'The M2 Asset Tracking Beacon is a rugged circular beacon with a silicone sealing ring, a replaceable coin cell and mounting slots. It also supports Wirepas Mesh, a network in which devices pass data on for each other, so coverage grows across a large site without cabling every corner.',
    [
      RwCase('Manufacturing', 'Work-in-progress tracking', Icons.factory_rounded, [
        'Fix M2 beacons on trolleys carrying parts between stations.',
        'Detect which area each trolley is in.',
        'Use the mesh to cover large halls with fewer gateways.',
        'Spot jams where work piles up.',
      ], 'The planner sees six trolleys waiting at Paint and none at Assembly, and moves work to clear the bottleneck.'),
      RwCase('Warehouses', 'Pallet and cart location', Icons.warehouse_rounded, [
        'Mount beacons on carts, pallets and equipment using the slots.',
        'Show each asset on a site plan.',
        'Find assets stored in the wrong zone.',
        'Support better stock and equipment audits.',
      ], 'A battery cart is not in the charging zone. The plan shows it parked at Dock 4, where the team collects it.'),
      RwCase('Construction sites', 'Equipment tracking', Icons.construction_rounded, [
        'Attach beacons to power tools, generators and scaffolding kits.',
        'Cover a wide open site using the mesh network.',
        'Know which equipment is on which floor.',
        'Reduce tool theft and loss.',
      ], 'A site manager checks the list at day end and sees one hammer drill never returned to the container.'),
      RwCase('Airports and ports', 'Ground equipment', Icons.flight_rounded, [
        'Tag baggage carts, ladders and service equipment.',
        'Keep track of items across large operational areas.',
        'See which items are idle and which are in use.',
        'Plan equipment sharing between teams.',
      ], 'Ground staff look for a free baggage cart and are sent to the nearest idle one instead of searching the apron.'),
      RwCase('Large campuses', 'Facility asset management', Icons.apartment_rounded, [
        'Tag shared items such as projectors, trolleys and cleaning machines.',
        'Locate assets across several buildings.',
        'Rugged body suits corridors, sheds and plant rooms.',
        'Replace the coin cell when it runs low.',
      ], 'A cleaning machine is booked in Block B but sits in Block D. The facilities team finds it on the map and brings it over.'),
    ],
  ),
  'M3': RealWorld(
    'The M3 Industrial Beacon is a heavy-duty, octagonal beacon with reinforced mounting slots at both ends. It is built for harsh warehouse and factory floors, and it supports Wirepas Mesh so that data can hop between devices across wide areas.',
    [
      RwCase('Factories', 'Forklift and vehicle tracking', Icons.factory_rounded, [
        'Strap an M3 to forklifts, tuggers and carts.',
        'Reinforced slots keep it fixed on moving vehicles.',
        'Map vehicle positions over the whole plant.',
        'Reduce idle time and traffic jams in aisles.',
      ], 'A shift lead sees three forklifts waiting at Gate 2 and sends one to Line 5 where material is needed.'),
      RwCase('Logistics yards', 'Container and trailer location', Icons.local_shipping_rounded, [
        'Fix beacons on containers, cages or trailers.',
        'Use the mesh to cover the yard.',
        'Know which bay each unit is parked in.',
        'Cut time spent searching a large yard.',
      ], 'A truck driver arrives for container C-204. The gate team sees it in Bay 17 and directs the driver there.'),
      RwCase('Heavy engineering', 'Moulds, jigs and fixtures', Icons.construction_rounded, [
        'Tag costly fixtures and moulds.',
        'See which machine or store each one is at.',
        'Protect them from loss between jobs.',
        'Reduce set-up delays.',
      ], 'A press needs mould M-12. The system shows it is still at the finishing area and it is moved before the job starts.'),
      RwCase('Warehouses', 'Equipment utilisation', Icons.warehouse_rounded, [
        'Tag reach trucks, pallet jacks and carts.',
        'Compare which assets work and which sit idle.',
        'Right-size the fleet based on real usage.',
        'Plan maintenance based on movement.',
      ], 'After a month of data, a manager finds four pallet jacks never leave one corner and moves them to a busier area.'),
      RwCase('Mining and utilities', 'Rugged field equipment', Icons.eco_rounded, [
        'Fix tough beacons to portable pumps and instruments.',
        'Keep working in dusty and rough conditions.',
        'Cover wide sites through mesh relaying.',
        'Know where shared equipment is left.',
      ], 'A field team looks for a portable pump at the end of a shift and finds it was left at the east pit.'),
    ],
  ),
  'M3mini': RealWorld(
    'The M3 mini is a compact version of the M3 industrial tag. It is closed with six perimeter screws and has top and bottom tie-down slots, so it can be strapped onto smaller items where the full-size M3 would not fit.',
    [
      RwCase('Workshops', 'Hand tool tracking', Icons.construction_rounded, [
        'Tie an M3 mini onto power tools and tool cases.',
        'Detect the zone where each tool is stored or used.',
        'Check tools in and out without paperwork.',
        'Reduce lost tools.',
      ], 'An electrician needs a rotary hammer. The app shows it is in Van 2, so he walks straight to it.'),
      RwCase('Logistics', 'Crate and tote tracking', Icons.local_shipping_rounded, [
        'Strap tags to returnable crates and totes.',
        'See where crates collect.',
        'Find crates that stay too long at one customer.',
        'Cut crate losses.',
      ], 'Twenty crates have not moved for two weeks. The team contacts the customer and gets them back.'),
      RwCase('Instrument labs', 'Instrument cases', Icons.science_rounded, [
        'Tag sensitive instrument cases.',
        'Detect when a case leaves its room.',
        'Know which lab holds which instrument.',
        'Support booking and audits.',
      ], 'A spectrum analyser case is taken to another lab. The log shows where, and the booking system is updated.'),
      RwCase('Factories', 'Maintenance kits', Icons.factory_rounded, [
        'Fix tags on maintenance trolleys and kits.',
        'Show which line a kit is at.',
        'Speed up breakdown response.',
        'Keep shared kits where they are needed.',
      ], 'A machine stops. The supervisor sees the nearest maintenance kit is two lines away and sends someone for it.'),
      RwCase('Event and rental companies', 'Rental equipment', Icons.event_rounded, [
        'Tag speakers, cases and cables.',
        'Check that every item is back after an event.',
        'Compare scanned items with the packing list.',
        'Reduce missing-equipment charges.',
      ], 'After a wedding event the crew finds one case missing from the van and goes back to the venue for it.'),
    ],
  ),
  'M4L': RealWorld(
    'The M4 Lite Tag is a slim, rectangular asset tag with rounded corners and a pull-tab insulator. You pull the tab, the tag starts, and it can be attached straight away. That makes it the right choice when hundreds of pallets or items must be tagged quickly.',
    [
      RwCase('Logistics', 'Pallet tracking', Icons.local_shipping_rounded, [
        'Pull the tab and stick an M4L on each pallet.',
        'Install gateways at docks and storage zones.',
        'See which zone each pallet was last detected in.',
        'Reduce pallets lost between warehouses.',
      ], 'A customer asks about pallet P-318. The team sees it is in Zone B and ready for loading.'),
      RwCase('Equipment rental', 'Rental asset control', Icons.event_rounded, [
        'Tag generators, scaffolds and power tools.',
        'Check items out and in by watching gateway detections.',
        'Know quickly which items are back in the yard.',
        'Lower the chance of unreturned equipment.',
      ], 'At closing time the yard manager sees two scaffold sets have not returned and calls the customer.'),
      RwCase('Warehouses', 'Bulk tagging of inventory', Icons.warehouse_rounded, [
        'Tag a whole batch of cartons in one shift.',
        'No tools or configuration needed on the floor.',
        'Group tags by shipment or order.',
        'Track the shipment as it moves between zones.',
      ], 'Two hundred cartons of a new order are tagged in under an hour, and the order is visible from the first move.'),
      RwCase('Hospitals', 'Wheelchairs and trolleys', Icons.local_hospital_rounded, [
        'Tag wheelchairs, stretchers and linen trolleys.',
        'Find the nearest free item.',
        'Show where these items collect.',
        'Support better distribution across wards.',
      ], 'The emergency desk needs a stretcher. The screen shows one idle in Corridor C, and a porter fetches it.'),
      RwCase('Airports', 'Baggage carts and trolleys', Icons.flight_rounded, [
        'Tag carts and trolleys in terminals.',
        'Detect where carts pile up.',
        'Send staff to collect carts where they are needed.',
        'Reduce time spent searching.',
      ], 'Carts pile up near Gate 9. The team collects them and returns them to arrivals.'),
    ],
  ),
  'M4P': RealWorld(
    'The M4P is an asset tag rated IP67, which means it is dust-tight and can survive temporary immersion in water. The M4PB variant also has a button on the front housing, so a person can send a signal on demand.',
    [
      RwCase('Food and beverage', 'Wash-down areas', Icons.restaurant_rounded, [
        'Tag trolleys, bins and carts that are hosed down.',
        'The IP67 body keeps working after cleaning.',
        'Know which area each trolley is in.',
        'Keep clean and dirty zones separate.',
      ], 'A trolley from the raw area appears in the packing area. The system alerts supervisors to move it back.'),
      RwCase('Logistics yards', 'Outdoor containers', Icons.local_shipping_rounded, [
        'Fix M4P tags on outdoor containers and cages.',
        'Withstand rain and splashes.',
        'Combine with an outdoor gateway.',
        'Know which yard bay holds each unit.',
      ], 'After a heavy rainstorm every tag still reports. The yard team continues loading without a manual count.'),
      RwCase('Cold chain', 'Cold-room trolleys', Icons.ac_unit_rounded, [
        'Tag trolleys that move between cold rooms and loading areas.',
        'Handle moisture and condensation.',
        'Know how long each trolley stays in the dock.',
        'Support smoother handovers.',
      ], 'A trolley with medicines has stayed at the dock too long. The team moves it back into the cold room.'),
      RwCase('Hospitals', 'Cleaning and sterilisation items', Icons.local_hospital_rounded, [
        'Tag items that are washed and disinfected often.',
        'Track which department holds them.',
        'Locate shared equipment quickly.',
        'Cut down time lost to searching.',
      ], 'A shared wheelchair is found in the sterilisation area, ready for the next patient.'),
      RwCase('Field service', 'Button-based requests (M4PB)', Icons.construction_rounded, [
        'Put an M4PB on a machine or a bin.',
        'Staff press the button to call for pickup or help.',
        'The system shows the location of the call.',
        'Replace paper request forms.',
      ], 'A full waste bin has an M4PB. A worker presses the button and the collection team sees which bin to empty.'),
    ],
  ),
  'M5': RealWorld(
    'The M5 High-Temp Resistant Tag is a durable tag for hot environments. It records temperature readings, up to 30,000 records, and still reports where the tagged item is. That gives you both a location and a temperature history for the same batch.',
    [
      RwCase('Heat treatment', 'Oven and furnace batches', Icons.local_fire_department_rounded, [
        'Fix an M5 on the batch or its carrier.',
        'Record temperature while it goes through the oven.',
        'Read the stored history afterwards.',
        'Keep proof that the batch saw the right heat.',
      ], 'A quality engineer reviews the log and confirms the batch stayed in the required range for the full cycle.'),
      RwCase('Foundries', 'Casting tracking', Icons.factory_rounded, [
        'Tag moulds and castings moving through hot areas.',
        'Know which step each batch has reached.',
        'Spot batches waiting too long.',
        'Reduce lost or mixed-up batches.',
      ], 'A casting batch is stuck before the cooling area. The supervisor finds it quickly and moves it on.'),
      RwCase('Drying and curing', 'Kilns and dryers', Icons.ac_unit_rounded, [
        'Track items placed in drying rooms.',
        'Log the temperature they actually experienced.',
        'Compare runs to find the best settings.',
        'Reduce rejected products.',
      ], 'Two ceramic batches dry differently. The logs show one rack was hotter, and the operator adjusts the layout.'),
      RwCase('Automotive and paint shops', 'Paint-baking lines', Icons.directions_car_rounded, [
        'Send tags through baking ovens with the parts.',
        'Record the temperature curve.',
        'Know where each part is on the line.',
        'Support quality audits.',
      ], 'A customer complaint about paint adhesion is checked against the stored temperature record for that batch.'),
      RwCase('Food processing', 'Heated process monitoring', Icons.restaurant_rounded, [
        'Place tags with trays going through hot processes.',
        'Log temperature during the cycle.',
        'Keep a record for hygiene checks.',
        'Find trays that were left behind.',
      ], 'An auditor asks for evidence of a process temperature. The team downloads the tag record for the batch.'),
    ],
  ),
  'L02': RealWorld(
    'The L02 BLE Location Tag is a circular tag that mounts with screws or 3M adhesive. A twist-off cover gives quick access to the coin battery, so the tag can stay in service for a long time with simple upkeep.',
    [
      RwCase('Offices', 'Room and desk markers', Icons.business_rounded, [
        'Stick L02 tags on walls, doors or desks.',
        'Phones detect the nearest tag.',
        'Use the tag ID to show the room name.',
        'Help visitors and staff find places.',
      ], 'A visitor opens the app and it shows Meeting Room 4 because the nearest L02 tag is mounted by its door.'),
      RwCase('Factories', 'Machine and area labels', Icons.factory_rounded, [
        'Screw the tag onto a machine or workstation.',
        'Link each tag ID to a machine record.',
        'Scan to see maintenance and checklists.',
        'Know when a worker is near a machine.',
      ], 'A technician walks up to a press and the app opens its service history automatically.'),
      RwCase('Hospitals', 'Staff and equipment tags', Icons.local_hospital_rounded, [
        'Carry the tag as a personnel or equipment tag.',
        'Use adhesive mounting where drilling is not allowed.',
        'Swap the battery on the spot.',
        'Keep tags in service for longer.',
      ], 'Facilities replace a coin battery in a few seconds during rounds and the tag keeps reporting.'),
      RwCase('Warehouses', 'Rack and zone markers', Icons.warehouse_rounded, [
        'Mount tags at rack ends and zone corners.',
        'Create a reference grid for the building.',
        'Help devices tell which zone they are in.',
        'Make later layout changes easy.',
      ], 'After a layout change, staff move the tags to the new aisles and the zones update.'),
      RwCase('Schools and colleges', 'Key and tool tracking', Icons.school_rounded, [
        'Attach tags to key sets and shared tools.',
        'Know which block holds them.',
        'Use gateways at entrances.',
        'Avoid lost keys.',
      ], 'The lab key set is missing. The office sees it was last detected at the staff room.'),
    ],
  ),

  // ───────── Personnel and safety ─────────
  'B1': RealWorld(
    'The B1 Bluetooth Panic Button is a portable personal safety beacon with a prominent red emergency button and an attached lanyard. When the person presses it, nearby gateways pick up the alert, and the system can show who pressed it and where.',
    [
      RwCase('Hotels', 'Housekeeping safety', Icons.hotel_rounded, [
        'Give each housekeeper a B1 on a lanyard.',
        'Gateways cover the guest-room floors.',
        'A press raises an alert with the floor and zone.',
        'Security can respond quickly.',
      ], 'A housekeeper feels unsafe in a corridor on Floor 6, presses the button, and security reaches her within minutes.'),
      RwCase('Hospitals', 'Lone-worker alerts', Icons.local_hospital_rounded, [
        'Staff on night shifts wear a B1.',
        'The alert shows the ward or corridor.',
        'Nearby staff are called first.',
        'Help is not delayed by searching.',
      ], 'A night nurse faces an aggressive visitor in the corridor. She presses B1 and colleagues arrive at once.'),
      RwCase('Factories', 'Machine area emergencies', Icons.factory_rounded, [
        'Operators carry a B1 in risky areas.',
        'A press tells the control room where help is needed.',
        'Works even if the worker cannot reach a phone.',
        'Supports quicker first aid.',
      ], 'A worker is hurt near the packing line. A colleague presses the button and the safety team goes to the right zone.'),
      RwCase('Schools and colleges', 'Staff and security', Icons.school_rounded, [
        'Give B1 to security staff and wardens.',
        'Raise alerts from hostels or ground areas.',
        'Show the nearest gateway location.',
        'Keep a log of alerts.',
      ], 'A warden at the hostel presses the button after a fall, and security sees the block immediately.'),
      RwCase('Retail and malls', 'Cleaners and guards', Icons.storefront_rounded, [
        'Cleaners and guards carry the button.',
        'Cover parking and back corridors.',
        'Allow silent alerts.',
        'Help in theft or safety incidents.',
      ], 'A guard in the basement sees a suspicious person, presses B1 quietly, and the control room dispatches help.'),
    ],
  ),
  'B2': RealWorld(
    'The B2 Smart Badge is a card-style badge worn like an ID card. It has a red alert button, three vertical LED status indicators and a side loop for lanyards or clips. It keeps the wearer visible to the system and lets them call for help.',
    [
      RwCase('Hospitals', 'Staff location and alerts', Icons.local_hospital_rounded, [
        'Doctors and nurses wear the B2 as an ID badge.',
        'Gateways show the department each person is in.',
        'The button calls for help.',
        'LEDs show status at a glance.',
      ], 'A code-blue call is raised and the system shows which nurses are closest to the ward.'),
      RwCase('Offices and campuses', 'Visitor tracking', Icons.business_rounded, [
        'Issue a B2 to every visitor at reception.',
        'See which areas visitors enter.',
        'Return the badge at exit.',
        'Raise an alert if a visitor goes into a restricted zone.',
      ], 'A visitor walks into the server area. Security is notified and escorts the visitor back.'),
      RwCase('Factories', 'Worker safety and muster', Icons.factory_rounded, [
        'Workers wear the badge in the plant.',
        'See who is in each area.',
        'During an evacuation, check who is not at the assembly point.',
        'Use the button for emergencies.',
      ], 'During a drill, the safety officer sees three people still in Hall 2 and sends a team.'),
      RwCase('Exhibitions', 'Visitor engagement', Icons.event_rounded, [
        'Hand out badges at the entrance.',
        'Count which booths attract the most visitors.',
        'Show crowd areas on a plan.',
        'Help organisers plan layout.',
      ], 'After day one the organiser sees Hall B had few visitors and moves signage for day two.'),
      RwCase('Care homes', 'Assistance requests', Icons.elderly_rounded, [
        'Staff and residents wear badges.',
        'Press the button to ask for help.',
        'Show which room the call came from.',
        'Cut down response times.',
      ], 'A resident presses the alert in the lounge, and the nearest carer is guided there.'),
    ],
  ),
  'W3': RealWorld(
    'The W3 Pro SmartGuard Wristband is a wrist-worn Bluetooth device with a round module on a light strap. It suits people for whom a badge or lanyard is not practical, because it stays on hands-free and does not get in the way of work.',
    [
      RwCase('Care homes', 'Resident monitoring', Icons.elderly_rounded, [
        'Residents wear the W3 on the wrist.',
        'Gateways show which area each resident is in.',
        'Staff can spot when someone leaves a safe zone.',
        'No need to remember a badge.',
      ], 'A resident walks toward the exit door at night. Staff are alerted and guide him back.'),
      RwCase('Hospitals', 'Patient identification and location', Icons.local_hospital_rounded, [
        'Patients wear the band during their stay.',
        'Find a patient waiting in a department.',
        'Keep track of movement between wards and labs.',
        'Reduce missing-patient searches.',
      ], 'A patient is wanted in radiology. The desk sees she is still in the waiting area.'),
      RwCase('Factories', 'Hands-free worker tracking', Icons.factory_rounded, [
        'Workers who wear gloves use a wristband.',
        'See which workers are in hazardous zones.',
        'Support safety counts at assembly points.',
        'Light and comfortable to wear all day.',
      ], 'A worker enters a restricted press area and the supervisor is notified.'),
      RwCase('Events and venues', 'Crowd flow', Icons.event_rounded, [
        'Give wristbands at entry.',
        'See how people move between zones.',
        'Manage queues and capacity.',
        'Help staff find lost children or guests.',
      ], 'At a festival, organisers see one gate is overloaded and open another one.'),
      RwCase('Schools and trips', 'Group safety', Icons.school_rounded, [
        'Students wear a band during outings.',
        'Gateways or a teacher phone detect the group.',
        'Know if someone moves far from the group.',
        'Quick head counts.',
      ], 'On a field trip, the teacher is alerted when one student drifts away from the group area.'),
    ],
  ),

  // ───────── Navigation and location ─────────
  'H2': RealWorld(
    'The H2 Indoor Navigation Beacon is a Bluetooth Low Energy (BLE) beacon designed to help businesses identify indoor locations, detect nearby devices, provide navigation assistance, and monitor the proximity of people or assets. Think of it as a small wireless transmitter that continuously broadcasts Bluetooth signals. A smartphone, BLE scanner or compatible gateway can detect those signals and estimate how close it is to the beacon.',
    [
      RwCase('Hospitals', 'Indoor navigation', Icons.local_hospital_rounded, [
        'Install H2 beacons in corridors, departments and waiting areas.',
        'Help patients find ICU, OPD, pharmacy and laboratories.',
        'Display indoor directions on a Flutter mobile app.',
        'Show nearby departments based on beacon signals.',
      ], 'A visitor wants to find Room 205. The app guides them through the hospital.'),
      RwCase('Warehouses', 'Asset tracking', Icons.warehouse_rounded, [
        'Attach H2 beacons to movable equipment.',
        'Install BLE gateways in different warehouse zones.',
        'Detect which gateway receives each beacon.',
        'Display the asset last detected zone.',
      ], 'Find a particular trolley, laptop or machine in Warehouse Zone A or B.'),
      RwCase('Exhibitions', 'Visitor navigation', Icons.event_rounded, [
        'Install H2 beacons at exhibition booths.',
        'Identify nearby booths using RSSI (signal strength).',
        'Show booth information and directions.',
        'Display nearby exhibitors in the visitor app.',
      ], 'A visitor searches for the Galore Systems booth and gets directions.'),
      RwCase('Colleges', 'Student navigation', Icons.school_rounded, [
        'Install beacons in classrooms and laboratories.',
        'Help students find rooms.',
        'Identify nearby departments.',
        'Provide location-based announcements.',
      ], 'A student searches for Computer Lab 3 and sees the route.'),
      RwCase('Shopping malls', 'Location-based marketing', Icons.storefront_rounded, [
        'Install beacons near shops and entrances.',
        'Detect when visitors approach a particular store.',
        'Show offers and promotions in the app.',
        'Help customers find stores and facilities.',
      ], 'When someone approaches a clothing store, the app displays its current offers.'),
    ],
  ),
  'H2A': RealWorld(
    'The H2A Location Beacon is a round, low-profile beacon with a perforated face, made for ceiling or wall mounting. Each H2A broadcasts its own ID. A phone app compares the strength of the signals it hears, picks the strongest, and so knows which spot the user is standing at. This is the beacon used in the Expo app.',
    [
      RwCase('Exhibitions and expos', 'Booth detection', Icons.event_rounded, [
        'Place one H2A at each booth.',
        'The visitor app picks the strongest signal.',
        'Open the exhibitor information for that booth.',
        'Count visits per booth for the organiser.',
      ], 'A visitor stands at the Galore Systems stand and the app shows the company page, brochures and contact options.'),
      RwCase('Museums and galleries', 'Self-guided tours', Icons.museum_rounded, [
        'Mount beacons next to exhibits.',
        'The app shows the story for the nearest exhibit.',
        'No QR code scanning is needed.',
        'Collect visitor flow data for curators.',
      ], 'A visitor walks to a painting and the audio guide starts by itself.'),
      RwCase('Shopping malls', 'Proximity offers', Icons.storefront_rounded, [
        'Fit beacons at shop entrances.',
        'Detect when a shopper is close.',
        'Show a coupon or the daily deal.',
        'Measure which shops get the most walk-ins.',
      ], 'A shopper near a sports store gets a notification about a running-shoe discount.'),
      RwCase('Airports and stations', 'Zone information', Icons.flight_rounded, [
        'Mount beacons at gates, counters and lounges.',
        'Show the right information for the zone.',
        'Help travellers find services.',
        'Learn which areas get crowded.',
      ], 'A traveller near Gate 12 sees the boarding time and the closest food court.'),
      RwCase('Offices and campuses', 'Zone-based check-in', Icons.business_rounded, [
        'Mount beacons in reception and meeting rooms.',
        'Detect a person entering a zone.',
        'Trigger a welcome or check-in screen.',
        'Log which rooms are visited.',
      ], 'A guest enters the lobby and the host receives a notification that the guest has arrived.'),
    ],
  ),
  'L03': RealWorld(
    'The L03 Navigation Anchor is a rounded-square anchor with a central button outlined by a blue LED ring. It is built for Wirepas Mesh positioning networks. Anchors installed at known places form a reference grid, and tags or people are located against that grid over a large area.',
    [
      RwCase('Factories', 'Plant-wide positioning', Icons.factory_rounded, [
        'Install anchors on walls and columns in each hall.',
        'The mesh carries data across the plant.',
        'Locate tags on vehicles, tools and workers.',
        'See movement on a site plan.',
      ], 'A planner sees a tugger train stuck near Hall 3 and sends help.'),
      RwCase('Logistics hubs', 'Cross-dock tracking', Icons.local_shipping_rounded, [
        'Anchors at docks and sorting areas.',
        'Track carts and pallets across the hub.',
        'Know where parcels wait the longest.',
        'Improve flow between docks.',
      ], 'The hub manager notices carts waiting at Dock 5 and reassigns staff.'),
      RwCase('Hospitals', 'Large building positioning', Icons.local_hospital_rounded, [
        'Place anchors along corridors and wards.',
        'Locate staff badges and equipment.',
        'Use the button for local functions or calls.',
        'Cover multiple floors.',
      ], 'A porter is guided to the nearest free wheelchair using the anchor grid.'),
      RwCase('Airports and malls', 'Wide-area guidance', Icons.flight_rounded, [
        'Fix anchors in public halls.',
        'Provide position data for apps and staff tools.',
        'Scale the area by adding more anchors.',
        'Keep wiring low.',
      ], 'During a busy event, staff see crowd density by zone and open extra counters.'),
      RwCase('Mines and large sites', 'Worker safety zones', Icons.construction_rounded, [
        'Set anchors at entry points and work areas.',
        'Know which zone each worker is in.',
        'Support headcount during emergencies.',
        'Extend coverage by adding anchors.',
      ], 'After an alarm, the control room lists everyone still inside Zone 4.'),
    ],
  ),

  // ───────── Sensors ─────────
  'H4': RealWorld(
    'The H4 and H4 Pro are temperature and humidity beacons. They measure both values and broadcast them over Bluetooth, and readings reach a dashboard through a gateway. When conditions drift out of range, the system can raise an alert.',
    [
      RwCase('Cold chain and pharma', 'Cold store monitoring', Icons.ac_unit_rounded, [
        'Place H4 sensors in cold rooms and fridges.',
        'Collect readings through a gateway.',
        'Alert when temperature leaves the allowed band.',
        'Keep a history for audits.',
      ], 'A fridge door is left open overnight. The manager gets an alert and saves the vaccine stock.'),
      RwCase('Data centres', 'Server room climate', Icons.dns_rounded, [
        'Fit sensors near racks.',
        'Watch temperature and humidity trends.',
        'Warn before equipment overheats.',
        'Compare zones to find hotspots.',
      ], 'One rack runs warmer than the others, so the team adjusts airflow before a failure.'),
      RwCase('Museums and archives', 'Collection protection', Icons.museum_rounded, [
        'Place sensors in galleries and storage.',
        'Keep humidity in a safe range for paper and artefacts.',
        'Log long-term conditions.',
        'Support insurance and loan requirements.',
      ], 'Humidity rises in the archive basement. Staff run a dehumidifier before documents are damaged.'),
      RwCase('Agriculture', 'Greenhouses', Icons.eco_rounded, [
        'Hang sensors at plant height.',
        'Track temperature and humidity across the day.',
        'Adjust vents and misting.',
        'Reduce crop loss.',
      ], 'A greenhouse overheats at noon. The grower opens vents sooner and protects the seedlings.'),
      RwCase('Food and restaurants', 'Storage compliance', Icons.restaurant_rounded, [
        'Place sensors in kitchens and stores.',
        'Check that storage temperatures are held.',
        'Keep records for hygiene inspections.',
        'Alert staff when something drifts.',
      ], 'An inspector asks for temperature records. The restaurant shows the history from the sensor.'),
    ],
  ),
  'PIR': RealWorld(
    'The PIR PRESENCE Beacon has a passive infrared sensor behind a domed Fresnel lens. It detects human motion and so tells the system whether a room or space is occupied. The data can drive cleaning, lighting, booking and space planning.',
    [
      RwCase('Smart offices', 'Meeting room occupancy', Icons.meeting_room_rounded, [
        'Mount a PIR in each meeting room.',
        'Compare booking with real presence.',
        'Release rooms that are booked but empty.',
        'Report real utilisation.',
      ], 'A room booked for 10:00 is empty at 10:15. The system frees it for other teams.'),
      RwCase('Facilities', 'Washroom cleaning', Icons.wc_rounded, [
        'Count visits using presence data.',
        'Clean after a number of uses, not by timetable.',
        'Spot washrooms with heavy traffic.',
        'Save cleaning time.',
      ], 'The cleaner is sent to the busiest washroom first, and a quiet one is skipped.'),
      RwCase('Energy saving', 'Lighting and climate', Icons.eco_rounded, [
        'Use presence to switch off lights in empty rooms.',
        'Reduce air-conditioning in unused areas.',
        'Track unused space across floors.',
        'Lower energy cost.',
      ], 'Lights in an empty training hall switch off automatically after people leave.'),
      RwCase('Hospitals and care homes', 'Room activity', Icons.local_hospital_rounded, [
        'Detect movement in patient rooms.',
        'Notice if a room shows no movement for a long time.',
        'Support staff rounds.',
        'Avoid unnecessary disturbance.',
      ], 'No movement is detected in a room for many hours and the nurse checks on the patient.'),
      RwCase('Retail', 'Zone traffic', Icons.storefront_rounded, [
        'Place sensors at aisles or displays.',
        'Count activity by zone.',
        'Compare displays and promotions.',
        'Plan staffing.',
      ], 'A new display gets twice as much activity as the old one, so the store expands it.'),
    ],
  ),
  'TOF': RealWorld(
    'The TOF Sensor Beacon uses time-of-flight sensing. It measures distance by timing how long a light pulse takes to bounce back, so it can sense objects or fill levels without touching them, and it reports the result over Bluetooth.',
    [
      RwCase('Waste management', 'Bin fill level', Icons.delete_rounded, [
        'Mount the sensor above or inside the bin lid.',
        'Measure the distance to the waste surface.',
        'Report how full the bin is.',
        'Collect bins only when they are full.',
      ], 'A campus empties only the bins above 80 percent full, which saves trips.'),
      RwCase('Parking', 'Bay occupancy', Icons.local_parking_rounded, [
        'Mount a sensor above each bay.',
        'Detect whether a vehicle is present.',
        'Show free bays in an app.',
        'Reduce time spent circling.',
      ], 'A driver sees on the app that Level 2 has free bays and drives straight there.'),
      RwCase('Warehouses', 'Stock level checks', Icons.warehouse_rounded, [
        'Place sensors facing bins or shelves.',
        'Detect when a bin is empty or full.',
        'Trigger a refill request.',
        'Avoid out-of-stock situations.',
      ], 'A bin of fasteners is empty and the system automatically asks for a refill.'),
      RwCase('Buildings', 'Door and object detection', Icons.business_rounded, [
        'Aim the sensor at a doorway or passage.',
        'Detect when something passes or stays.',
        'Count entries or detect blocked exits.',
        'Work without any contact.',
      ], 'A fire exit is blocked by boxes. The sensor reports it and staff clear the path.'),
      RwCase('Industry', 'Tank and container levels', Icons.factory_rounded, [
        'Measure material height in open containers.',
        'Report the level over Bluetooth.',
        'Alert when the level is low.',
        'Reduce manual dip checks.',
      ], 'A supplier is warned that a hopper is nearly empty and schedules a delivery.'),
    ],
  ),
  'S05T': RealWorld(
    'The S05T is a flat, card-style Bluetooth temperature logger with a QR code and a device ID printed on its label. It records temperature while travelling with the goods, so on arrival the history shows whether the cold chain held.',
    [
      RwCase('Pharma', 'Vaccine shipments', Icons.medical_services_rounded, [
        'Place an S05T inside each shipment box.',
        'Scan the QR code at dispatch and at delivery.',
        'Read the temperature history on arrival.',
        'Accept or reject based on the record.',
      ], 'A clinic checks the logger on arrival and sees the vaccines stayed in range for the whole trip.'),
      RwCase('Food transport', 'Chilled and frozen goods', Icons.ac_unit_rounded, [
        'Put loggers with perishable cartons.',
        'Check readings at each handover.',
        'Find where the temperature rose.',
        'Settle claims with evidence.',
      ], 'A fish consignment arrives warm. The record shows the rise happened during a long stop at a depot.'),
      RwCase('Parcel and courier', 'High-value parcels', Icons.local_shipping_rounded, [
        'Add a logger to sensitive parcels.',
        'Identify it by the QR code.',
        'Review the history after delivery.',
        'Improve packaging based on data.',
      ], 'A lab sample courier compares routes and picks the one that keeps samples cooler.'),
      RwCase('Hospitals and labs', 'Sample transport', Icons.local_hospital_rounded, [
        'Send loggers with blood and tissue samples.',
        'Link each logger to a sample batch.',
        'Check the record before testing.',
        'Avoid tests on spoiled samples.',
      ], 'A lab sees a sample batch went above the limit and requests a new collection.'),
      RwCase('Storage and audits', 'Proof for inspections', Icons.security_rounded, [
        'Keep loggers records with each batch.',
        'Show them to auditors and customers.',
        'Reduce paper logs.',
        'Build trust in the supply chain.',
      ], 'An auditor requests proof for last month. The company produces records for each shipment.'),
    ],
  ),

  // ───────── Gateways ─────────
  'GW1': RealWorld(
    'The MKGW1-BW Pro is an indoor Bluetooth gateway with dual external antennas. It listens for nearby tags, beacons and sensors, and sends what it hears to the cloud over Wi-Fi or Ethernet. It is the link that turns Bluetooth signals into data on a dashboard.',
    [
      RwCase('Offices', 'Room-level visibility', Icons.business_rounded, [
        'Place one gateway per floor or zone.',
        'Collect data from tags and sensors nearby.',
        'Send it to the cloud over the office network.',
        'Show asset and people presence on a dashboard.',
      ], 'Facilities see which floor a shared projector is on without anyone walking around.'),
      RwCase('Retail', 'Shop floor monitoring', Icons.storefront_rounded, [
        'Install gateways in sales areas and stockrooms.',
        'Read tags on high-value items.',
        'Detect items moving between zones.',
        'Support stock checks.',
      ], 'A store sees that a display unit moved to the stockroom and was not returned.'),
      RwCase('Warehouses', 'Zone-based tracking', Icons.warehouse_rounded, [
        'Cover each storage zone with a gateway.',
        'Use two antennas for better reception.',
        'Report which gateway hears each tag.',
        'Show the last known zone.',
      ], 'A pallet is shown in Zone C because the Zone C gateway reported it last.'),
      RwCase('Cold chain', 'Storage sensor collection', Icons.ac_unit_rounded, [
        'Place a gateway near cold rooms.',
        'Collect temperature readings from sensors.',
        'Upload them for alerts and reports.',
        'Keep history for audits.',
      ], 'The gateway uploads readings from H4 sensors and the system alerts staff when a room is too warm.'),
      RwCase('Schools and colleges', 'Lab and block coverage', Icons.school_rounded, [
        'Install gateways in labs and corridors.',
        'Track tagged equipment.',
        'Use the existing Wi-Fi or Ethernet.',
        'Expand by adding gateways.',
      ], 'The college sees which lab each tagged instrument sits in at the end of the day.'),
    ],
  ),
  'GW3': RealWorld(
    'The MKGW3 is an indoor gateway with Power over Ethernet (PoE) and a single external antenna. One network cable carries both power and data, so installers can fix it on a ceiling or wall without needing a power socket nearby.',
    [
      RwCase('Hospitals', 'Ceiling installation', Icons.local_hospital_rounded, [
        'Mount gateways above corridors and wards.',
        'Power them through the network cable.',
        'Collect data from badges, tags and sensors.',
        'Keep clean installations without extra wiring.',
      ], 'IT installs gateways along a ward corridor with one cable each, and staff badges show up on the map the same day.'),
      RwCase('Large offices', 'Fixed coverage', Icons.business_rounded, [
        'Place gateways on ceilings of each zone.',
        'Use PoE switches already in the building.',
        'Track assets and room usage.',
        'Add gateways easily later.',
      ], 'A new floor is covered by eight gateways in one afternoon.'),
      RwCase('Warehouses', 'High-ceiling coverage', Icons.warehouse_rounded, [
        'Fix gateways high on beams or walls.',
        'No power outlets needed.',
        'Read tags across aisles.',
        'Keep forklift paths clear.',
      ], 'Gateways on the roof beams cover the aisles without any cabling on the floor.'),
      RwCase('Factories', 'Production floor', Icons.factory_rounded, [
        'Place gateways above lines.',
        'Track carts, tools and workers.',
        'Use the same cable for power and data.',
        'Reduce installation time.',
      ], 'A plant adds coverage to a new line by running one network cable per gateway.'),
      RwCase('Malls and airports', 'Public area coverage', Icons.flight_rounded, [
        'Hide gateways in ceilings.',
        'Collect data from beacons and staff tags.',
        'Support wayfinding and crowd data.',
        'Keep the look of the space tidy.',
      ], 'An airport gets live data from its beacons through ceiling gateways, with no visible power cables.'),
    ],
  ),
  'GW4': RealWorld(
    'The MKGW4 is a weatherproof, ruggedized outdoor gateway with a high-gain antenna and a sealed housing. It connects through a cellular network, so it needs neither Wi-Fi nor a wired connection. That makes it suitable for yards and remote sites.',
    [
      RwCase('Logistics yards', 'Container yard coverage', Icons.local_shipping_rounded, [
        'Mount gateways on poles around the yard.',
        'Listen to tags on containers and trailers.',
        'Send data through the mobile network.',
        'See which bay each unit is in.',
      ], 'A yard manager finds a container in Row F on the map instead of driving around.'),
      RwCase('Construction sites', 'Temporary site tracking', Icons.construction_rounded, [
        'Place a gateway on site early.',
        'No fixed network is needed.',
        'Track tools and equipment tags.',
        'Move it when the site changes.',
      ], 'A contractor sees that a generator left the site gate and informs the owner.'),
      RwCase('Remote sites', 'Pipelines, farms and mines', Icons.eco_rounded, [
        'Install the gateway where no Wi-Fi exists.',
        'Collect sensor and tag data locally.',
        'Upload using cellular.',
        'Withstand weather.',
      ], 'A farm gets temperature readings from a distant shed through a pole-mounted gateway.'),
      RwCase('Cold chain', 'Loading bays and trucks', Icons.ac_unit_rounded, [
        'Cover outdoor loading areas.',
        'Collect logger data as vehicles arrive.',
        'Upload records without a local network.',
        'Support delivery checks.',
      ], 'A truck arrives at the depot and its logger records are uploaded before the doors open.'),
      RwCase('Ports and airports', 'Outdoor operations', Icons.flight_rounded, [
        'Cover aprons and quay areas.',
        'Track carts and ground equipment.',
        'Use a rugged outdoor housing.',
        'Keep working in rain and heat.',
      ], 'Ground handlers find the closest idle cart on the apron through the outdoor gateway data.'),
    ],
  ),
};
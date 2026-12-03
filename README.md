**# Galore IoT Knowledge Hub**



A Flutter-based desktop application developed to showcase Galore's industrial IoT products and their real-world applications. The application provides an interactive catalogue of BLE beacons, asset tracking devices, safety wearables, environmental sensors and gateways.



The application includes 22 products across 5 categories and 6 industry-specific use cases. All product information is stored locally, allowing the application to work offline without a backend.



**## Features**



\- Interactive dashboard with featured products and category overview.

\- Product catalogue with search and category-based filtering.

\- Detailed product specifications and deployment scenarios.

\- Industry-specific use cases with problem statements, solutions and expected outcomes.

\- Related product recommendations.

\- Responsive navigation and adaptive layouts.

\- Offline access to product information.



**## Product Categories**



| Category | Products |

|---|---|

| Asset Tags \& Beacons | M1, M1P, M2, M3, M3 Mini, M4 Lite, M4P, M4PB, M5, L02 |

| Personnel \& Safety | B1, B2, W3 Pro |

| Navigation \& Location | H2, H2A, L03 |

| Sensors | H4, H4 Pro, PIR, TOF, S05T |

| Gateways | MKGW1-BW Pro, MKGW3, MKGW4 |



**## Application Modules**



**### Dashboard**



Displays product statistics, featured products and available categories. Users can navigate directly to the product catalogue or industry use cases.



**### Product Catalogue**



Provides a searchable collection of IoT products with category-based filtering. Products can be searched using their name, model number, description or application area.



**### Product Details**



Displays individual product information, including:



\- Product overview and key features

\- Technical specifications

\- Deployment scenarios

\- Real-world applications

\- Related products



**### Industry Use Cases**



Demonstrates the implementation of IoT solutions across different industries:



\- Warehouse and Logistics

\- Hospitals and Healthcare

\- Cold Chain and Pharmaceuticals

\- Smart Buildings and Offices

\- Malls, Airports and Exhibitions

\- Manufacturing and Heavy Industries



Each use case includes the industry challenge, proposed IoT solution, expected outcomes and relevant products.



**## Tech Stack**



| Technology | Description |

|---|---|

| Flutter | Application development |

| Dart | Programming language |

| Material 3 | UI design |

| Windows | Desktop platform |

| Local Data | Product and use-case information |



**## Responsive Design**



The application supports adaptive layouts based on the available window width.



\- Desktop (≥ 1000px): Expanded sidebar navigation.

\- Tablet-sized window (700–999px): Compact sidebar navigation.

\- Mobile-sized window (< 700px): Bottom navigation bar.



**## Project Structure**



&#x20;   lib/

&#x20;   ├── main.dart

&#x20;   ├── home\_page.dart

&#x20;   ├── products\_page.dart

&#x20;   ├── detail\_page.dart

&#x20;   ├── usecases\_page.dart

&#x20;   ├── models.dart

&#x20;   ├── products\_data.dart

&#x20;   ├── realworld\_data.dart

&#x20;   ├── widgets.dart

&#x20;   ├── responsive.dart

&#x20;   └── theme.dart



&#x20;   assets/

&#x20;   └── Product images, logo and use-case images



&#x20;   windows/

&#x20;   pubspec.yaml

&#x20;   README.md



**## Getting Started**



**### Prerequisites**



\- Flutter SDK

\- Dart SDK

\- Visual Studio with Desktop development with C++

\- Windows desktop support



**### Installation**



Navigate to the project directory and install the dependencies:



&#x20;   flutter pub get



Enable Windows desktop support if required:



&#x20;   flutter config --enable-windows-desktop



Run the application:



&#x20;   flutter run -d windows



**### Build**



To generate a release build for Windows:



&#x20;   flutter build windows



**## Project Objective**



To develop a centralized platform for exploring industrial IoT products, understanding their technical capabilities and identifying suitable solutions for different industry requirements.


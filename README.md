# 

# \# Galore IoT Knowledge Hub

# 

# \## Project Overview

# 

# Galore IoT Knowledge Hub is a Flutter-based responsive application designed to provide a centralized platform for exploring IoT products, product categories and real-world industrial use cases.

# 

# The application provides an organized interface for browsing IoT tags, beacons, sensors and gateways, viewing individual product information and understanding their practical applications.

# 

# \## Key Features

# 

# \- Interactive IoT product dashboard.

# \- Categorized IoT product catalog.

# \- Category-based product navigation.

# \- Individual product detail pages.

# \- Real-world IoT use case exploration.

# \- Dynamic product and category counts.

# \- Responsive desktop, tablet and mobile layouts.

# \- Adaptive sidebar and bottom navigation.

# \- Custom application theme and company branding.

# \- Dynamic page titles and category information.

# \- Centralized product data and reusable data models.

# 

# \## Technologies Used

# 

# \- Flutter

# \- Dart

# \- Material UI

# \- Flutter Stateful and Stateless Widgets

# \- MediaQuery for responsive layouts

# \- Local product data and image assets

# \- State management using setState()

# 

# \## Application Working Flow

# 

# \### 1. Application Initialization

# 

# The application starts from main.dart and initializes CatalogApp using Flutter's runApp() method.

# 

# CatalogApp configures the application title, custom theme and loads the main Shell widget.

# 

# \### 2. Dashboard

# 

# The Dashboard is the default landing page of the application.

# 

# Users can explore the IoT product range, navigate to available sections, select product categories and open individual product details.

# 

# \### 3. Product Catalog

# 

# The Products section provides access to IoT devices, including:

# 

# \- IoT Tags

# \- BLE Beacons

# \- Sensors

# \- Gateways

# 

# When a category is selected from the Dashboard, the application automatically navigates to the Products page with the selected category.

# 

# Users can open individual products to explore their details.

# 

# \### 4. Product Details

# 

# When a product is selected, the application stores the selected Product object and displays the ProductDetail widget.

# 

# The application header dynamically updates with the product name and category.

# 

# Users can return to the previous section or open another product through the provided navigation callbacks.

# 

# \### 5. Use Cases

# 

# The Use Cases section presents practical applications of IoT products in real-world environments.

# 

# Users can explore relevant products directly from the Use Cases page.

# 

# \### 6. Responsive Layout

# 

# The application dynamically adapts its navigation and layout according to the available screen width.

# 

# \- Below 700 pixels: Mobile layout with bottom navigation.

# \- 700 to 999 pixels: Compact icon-based sidebar.

# \- 1000 pixels and above: Expanded desktop sidebar.

# 

# This provides a consistent browsing experience across different screen sizes.

# 

# \### 7. Navigation and State Management

# 

# The Shell widget manages the application navigation using three primary state variables:

# 

# \- \_i: Stores the selected navigation section.

# \- \_open: Stores the currently selected product.

# \- \_cat: Stores the selected product category.

# 

# The setState() method updates the interface whenever a user changes sections, selects a category or opens a product.

# 

# \## Application Flow Diagram

# 

# ```mermaid

# flowchart TD

# &#x20;   A\[Launch Application] --> B\[Initialize CatalogApp]

# &#x20;   B --> C\[Load Main Shell]

# &#x20;   C --> D\[Dashboard]

# &#x20;   D --> E\[Product Catalog]

# &#x20;   D --> F\[Select Product Category]

# &#x20;   D --> G\[Use Cases]

# &#x20;   D --> H\[Product Details]

# &#x20;   F --> E

# &#x20;   E --> H

# &#x20;   G --> H

# &#x20;   H --> I\[Return to Previous Section]

# ```

# 

# \## Project Structure

# 

# ```text

# iot\_catalog/

# ├── lib/

# │   ├── main.dart

# │   ├── home\_page.dart

# │   ├── products\_page.dart

# │   ├── detail\_page.dart

# │   ├── usecases\_page.dart

# │   ├── products\_data.dart

# │   ├── models.dart

# │   ├── responsive.dart

# │   └── theme.dart

# ├── assets/

# │   └── products/

# ├── test/

# ├── windows/

# ├── pubspec.yaml

# └── README.md

# ```

# 

# \## Module Description

# 

# | File | Responsibility |

# |------|----------------|

# | main.dart | Application initialization, navigation and state management |

# | home\_page.dart | Dashboard and product category navigation |

# | products\_page.dart | Product catalog and category-based browsing |

# | detail\_page.dart | Individual product details |

# | usecases\_page.dart | Real-world IoT use case presentation |

# | products\_data.dart | Centralized product and category data |

# | models.dart | Product and category data models |

# | responsive.dart | Responsive layout utilities |

# | theme.dart | Application colors, typography and styling |

# | assets/products/ | Product images and branding assets |

# 

# \## Prerequisites

# 

# \- Flutter SDK

# \- Dart SDK

# \- Android Studio or Visual Studio Code

# \- Git

# \- Windows desktop development tools for Windows execution

# 

# \## Installation and Execution

# 

# \### Clone the Repository

# 

# ```bash

# git clone https://github.com/tanishkaa001/galore-iot-knowledge-hub.git

# ```

# 

# \### Navigate to the Project Directory

# 

# ```bash

# cd galore-iot-knowledge-hub

# ```

# 

# \### Install Dependencies

# 

# ```bash

# flutter pub get

# ```

# 

# \### Run the Application

# 

# ```bash

# flutter run

# ```

# 

# \### Run on Windows

# 

# ```bash

# flutter run -d windows

# ```

# 

# \## Project Objective

# 

# The objective of Galore IoT Knowledge Hub is to simplify IoT product exploration by providing a centralized, structured and user-friendly platform for understanding IoT devices, product categories and their practical applications.




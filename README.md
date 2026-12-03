\*\*Galore IoT Knowledge Hub\*\*



Galore IoT Knowledge Hub is a Flutter desktop application that works as an interactive product catalogue for Galore's industrial IoT range. It covers BLE beacons, asset tracking tags, personnel safety wearables, environmental sensors and gateways. For every product, the app shows its technical specifications and the real-world industry situations where it is used.



\*\*About the Application\*\*



The application helps customers, sales teams and engineers understand what each IoT product does and where it fits. It contains 22 products in 5 categories and 6 industry use cases. All content is built into the app, so it works fully offline without any server or internet connection.



\*\*Key Features\*\*



\- \*\*Dashboard:\*\* a welcome banner, summary counts, a featured product carousel and the product categories.

\- \*\*Product Catalogue:\*\* all 22 products, with a search box and a filter by category.

\- \*\*Product Details:\*\* overview, key highlights, a typical deployment scenario, typical places of use, a full specifications table, real-world industry applications and related products.

\- \*\*Use Cases:\*\* 6 industries, each with a photo, the problem, the solution, the expected outcomes and the products used.

\- \*\*Responsive Design:\*\* the layout adjusts to the window size, from a full desktop sidebar to a phone-style bottom bar.



\*\*Application Workflow\*\*



\*\*Step 1: Opening the application\*\*



The app opens on the Dashboard. On the left is the navigation sidebar with the Galore logo, three menu options (Dashboard, Products and Use Cases) and a summary showing the total number of products and categories. The top bar shows the name of the current page and a short description of it.



\*\*Step 2: Dashboard\*\*



The Dashboard gives a quick overview of the whole product range.

\- The banner at the top introduces Galore's industrial IoT and indoor positioning solutions, with two buttons: Browse products and See use cases.

\- Below the banner, four summary cards show the number of products, categories, use cases and gateways.

\- The Featured Products carousel shows every product as a card. Move through it with the left and right arrow buttons, or by dragging with the mouse. Clicking a card opens that product's details.

\- The Product Categories section shows the 5 categories, each with its number of products. Clicking a category opens the Products page already filtered to that category.



\*\*Step 3: Browsing products\*\*



The Products page lists the products as cards.

\- Type in the search box to find products. The search matches the product name, its model code (for example M1P), its tagline and where it is used, so typing "warehouse" shows every product used in warehouses.

\- Choose a category from the dropdown to see only that category.

\- Click Reset to clear the search and the category filter.

\- The number of matching products is shown next to the filters.

\- Click View details on any card to open that product.



\*\*Step 4: Viewing product details\*\*



The Product Details page explains one product completely. The top bar changes to show the product's name and its category. The page shows:

\- a header with the product image, its name, tagline and badges

\- an overview of the product

\- its key highlights

\- a typical deployment scenario

\- the places where it is commonly used

\- a full technical specifications table

\- a numbered list of its real-world industry applications

\- related products; clicking one opens that product's details



Click Back to close the details and return to the page you opened the product from (Dashboard, Products or Use Cases).



\*\*Step 5: Exploring use cases\*\*



The Use Cases page shows how the products solve real industry problems. Each use case has:

\- a photo and the industry name

\- a short title

\- the expected outcomes, for example "Less time spent searching" or "Faster response to emergencies"

\- The Problem: the challenge the industry faces

\- The Solution: how the IoT products solve it

\- Products Used: small product tiles; clicking one opens that product's details directly



\*\*Step 6: Moving between pages\*\*



Clicking Dashboard, Products or Use Cases in the sidebar opens that page. Any open product is closed and any category filter is cleared, so every page starts fresh.



\*\*Product Categories\*\*



\- \*\*Asset Tags and Beacons:\*\* M1 Coin Beacon, M1P LED Tag, M2, M3, M3 mini, M4 Lite, M4P and M4PB, M5 High-Temp and L02.

\- \*\*Personnel and Safety:\*\* B1 Panic Button, B2 Smart Badge and W3 Pro SmartGuard Wristband.

\- \*\*Navigation and Location:\*\* H2 Indoor Navigation Beacon, H2A Location Beacon and L03 Navigation Anchor.

\- \*\*Sensors:\*\* H4 and H4 Pro Temperature and Humidity, PIR Presence, TOF Sensor and S05T Temperature Logger.

\- \*\*Gateways:\*\* MKGW1-BW Pro Indoor Gateway, MKGW3 Indoor PoE Gateway and MKGW4 Outdoor Cellular Gateway.



\*\*Industry Use Cases\*\*



\- \*\*Warehouse and Logistics:\*\* find any pallet, tool or cart in seconds.

\- \*\*Hospitals and Care Homes:\*\* keep patients, staff and equipment visible.

\- \*\*Cold Chain and Pharma:\*\* prove the temperature stayed in range.

\- \*\*Smart Buildings and Offices:\*\* use space based on real occupancy.

\- \*\*Malls, Airports and Expos:\*\* guide visitors indoors, where GPS does not work.

\- \*\*Factories and Heavy Industry:\*\* track assets in harsh, hot or wet places.



\*\*Responsive Layout\*\*



\- \*\*Wide windows (1000 pixels and above):\*\* full sidebar with the logo, menu names and product summary.

\- \*\*Medium windows (700 to 1000 pixels):\*\* compact sidebar with icons only; hover over an icon to see its name.

\- \*\*Narrow windows (below 700 pixels):\*\* the sidebar is replaced by a bottom navigation bar, like a mobile app.



\*\*Technology Used\*\*



\- \*\*Framework:\*\* Flutter with Material 3 design

\- \*\*Language:\*\* Dart

\- \*\*Platform:\*\* Windows desktop

\- \*\*Data:\*\* stored inside the application, with no backend or internet needed



\*\*Project Structure\*\*



\- \*\*main.dart:\*\* starts the app and builds the main layout with the sidebar, top bar and page switching.

\- \*\*home\_page.dart:\*\* the Dashboard, with the banner, summary cards, product carousel and categories.

\- \*\*products\_page.dart:\*\* the product catalogue, with search and category filter.

\- \*\*detail\_page.dart:\*\* the full details page for a single product.

\- \*\*usecases\_page.dart:\*\* the industry use cases and their content.

\- \*\*models.dart:\*\* defines the Product and Category data structures.

\- \*\*products\_data.dart:\*\* contains all 22 products.

\- \*\*realworld\_data.dart:\*\* contains the real-world applications for each product.

\- \*\*widgets.dart:\*\* shared design elements such as cards and product images.

\- \*\*responsive.dart:\*\* helpers for adjusting the layout to the screen size.

\- \*\*theme.dart:\*\* colours and text styles.

\- \*\*assets folder:\*\* product images, the Galore logo and use-case photos.



\*\*How to Run\*\*



1\. Install Flutter and enable Windows desktop support.

2\. Open a terminal in the project folder.

3\. Run \*\*flutter pub get\*\* to download the dependencies.

4\. Run \*\*flutter run -d windows\*\* to start the application.


1. Copy assets/products/*.png into your project's assets/products/ folder.
2. Add the assets block from pubspec_assets.txt to pubspec.yaml, run: flutter pub get
3. Replace lib/main.dart, home_page.dart, products_page.dart, detail_page.dart, widgets.dart.
4. DELETE lib/architecture_page.dart (How It Works page removed).
5. In lib/usecases_page.dart change ONE line:
     ProductImage(byCode(code), size: 40),
   to
     ImageTile(byCode(code), size: 44, radius: 10),
6. theme.dart, models.dart, products_data.dart stay unchanged.
7. Stop the app fully and run again (hot reload does not pick up new assets).

# ShopEase

Flutter assessment for No.1 Club: **Task 2** (product listing) and **Task 3** (3D purchase chart), switched with bottom tabs.

## Features
- Live products from https://fakestoreapi.com/products
- Search by title, pull-to-refresh, loading, error with retry, and empty states
- Card with image, title, price, category, rating and review count
- Product details screen
- Responsive grid: 2 columns on phones, 3 to 5 on wider screens
- Isometric stacked column chart drawn entirely with `CustomPainter`

## Technologies
Flutter, Dart, GetX, `http`, Clean Architecture (data, domain, presentation).

## Folder structure
```
lib/
  app/        bindings, routes, theme
  core/       constants, network, shared widgets
  features/
    home/           tab navigation
    products/       data, domain, presentation
    purchase_chart/ presentation (painter, data, view)
```

## Setup and run
Requires Flutter 3.27 or newer.

```bash
flutter create . --platforms=android --org com.example   # generates the Android build files
flutter pub get
flutter run
```

## Checks
```bash
dart format .
flutter analyze
flutter test
```

## Note on the chart
The assessment gives no purchase figures, and its axis steps are uneven. Segment heights are therefore matched to the reference image.

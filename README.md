# MyWardrobe – Digital Clothing Catalog & Outfit Planner

Minimalist personal digital wardrobe & outfit planner built with **Flutter (Material 3)**, featuring **Dual-Theme Light & Warm Editorial Dark Mode** and **Daily Feng Shui Outfit Recommendations**.

## Features
- **Auth Flow**: Login (with subtle top-right Light/Dark toggle) & Register screens.
- **Dashboard**: Greeting, summary stats, **Today's Feng Shui Vibe Card**, quick actions, and Recently Added carousel.
- **Wardrobe Catalog**: Search, category filter chips (`All`, `Tops`, `Bottoms`, `Outerwear`, `Shoes`, `Accessories`), 2-column grid with favorites toggle, and FAB `+`.
- **Add / Edit Clothing & Detail View**: Category chips, color palette dots, XS–XL size selector, description, edit & delete.
- **Outfit Planner**: `Match Today's Feng Shui` toggle, 5 selectable modular slots (`Top`, `Bottom`, `Outerwear`, `Shoes`, `Accessories`), live color harmony badge, and saved outfits sheet.
- **Daily Feng Shui Guide (`Today's Energy`)**: Calendar-mapped element (`Wood`, `Fire`, `Earth`, `Metal`, `Water`), lucky palette swatches, colors to minimize, and wardrobe matches.
- **Profile**: Edit Profile, Feng Shui element preference, **Appearance (Light / Dark Mode Switch)**, and Log Out.

## Color Palettes
- **Light Mode**: `#F7F3EB` Soft Cream · `#FFFFFF` White · `#E8DDCD` Warm Beige · `#A66C52` Terracotta · `#B99B7B` Muted Brown · `#49382F` Dark Brown
- **Dark Mode**: `#1C1714` Deep Espresso · `#27201C` Warm Charcoal · `#332A24` Soft Cocoa · `#C88266` Warm Terracotta · `#A88E75` Muted Sand · `#F5EFE6` Soft Cream · `#3D322B` hairline border

## Quick Setup
```bash
cd my_wardrobe
flutter create . --platforms=android
flutter pub get
flutter analyze
flutter run
```

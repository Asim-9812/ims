# IMS Application – Design System & UI Guidelines

This document establishes the official Design System and UI conventions for the IMS Flutter project. All UI implementations, custom widgets, and feature layouts **must** adhere strictly to the rules and design tokens documented here.

---

## 1. BRAND COLOR PALETTE

The source of truth for all application colors is centralized in `lib/core/managers/color_manager.dart`.

### Brand Colors Table

| Token Name | Hex Code | Visual Reference / Usage |
| :--- | :--- | :--- |
| `ColorManager.primary` | `#FD3706` | Brand Primary Red / Accent Buttons & Highlights |
| `ColorManager.black` | `#222026` | Main Dark Text, Secondary Buttons & Dark Elements |
| `ColorManager.success` | `#00BF00` | Success Indicators, Green Toasts & Badges |
| `ColorManager.progress` | `#226C87` | Active Progress, Informational Toasts & Badges |
| `ColorManager.error` | `#E03215` | Error Messages, Destructive Actions, Error Toasts |
| `ColorManager.warning` | `#F8D672` | Warning Alerts, Status Indicators |
| `ColorManager.darkGrey` | `#DBDBDB` | Borders, Outlines, Dividers, Disabled Backgrounds |
| `ColorManager.lightGrey` | `#F4F4F4` | Input Fields Background, Light Card Backgrounds |
| `ColorManager.grey` | `#A7A7A7` | Secondary / Subtitle Text, Disabled Text, Placeholders |

### Semantic Colors
- **Light Theme Background:** `#FFFFFF` (`backgroundLight`)
- **Light Surface / Card:** `#FFFFFF` (`surfaceLight` / `cardLight`)
- **Dark Theme Background:** `#141318` (`backgroundDark`)
- **Dark Surface / Card:** `#222026` / `#2A2830` (`surfaceDark` / `cardDark`)
- **Input Background:** `#F4F4F4` (Light) / `#2A2830` (Dark)
- **Overlay:** `Color(0x80000000)` (`overlay`)

> **RULE:** Never hardcode hexadecimal color strings (e.g. `Color(0xFFFD3706)` or `Colors.red`) directly inside feature widgets. Always reference `ColorManager.<token>`.

---

## 2. TYPOGRAPHY & FONT MANAGEMENT

Centralized in `lib/core/managers/font_manager.dart` and `lib/core/managers/typography_manager.dart`.

- **Font Family:** `Archivo`
- **Font Weights Registered:**
  - `FontManager.thin`: `FontWeight.w100` (`Archivo-Thin.ttf`)
  - `FontManager.extraLight`: `FontWeight.w200` (`Archivo-ExtraLight.ttf`)
  - `FontManager.light`: `FontWeight.w300` (`Archivo-Light.ttf`)
  - `FontManager.regular`: `FontWeight.w400` (`Archivo-Regular.ttf`)
  - `FontManager.medium`: `FontWeight.w500` (`Archivo-Medium.ttf`)
  - `FontManager.semiBold`: `FontWeight.w600` (`Archivo-SemiBold.ttf`)
  - `FontManager.bold`: `FontWeight.w700` (`Archivo-Bold.ttf`)
  - `FontManager.extraBold`: `FontWeight.w800` (`Archivo-ExtraBold.ttf`)
  - `FontManager.black`: `FontWeight.w900` (`Archivo-Black.ttf`)

### Typography Scale

| Style Method | Size | Weight | Line Height | Usage |
| :--- | :--- | :--- | :--- | :--- |
| `TypographyManager.getDisplayLarge()` | 32.0 | Bold | 1.2 | Hero headings, splash titles |
| `TypographyManager.getDisplayMedium()` | 28.0 | Bold | 1.2 | Primary page titles |
| `TypographyManager.getDisplaySmall()` | 24.0 | SemiBold | 1.25 | Section banners, feature titles |
| `TypographyManager.getHeadlineLarge()` | 22.0 | SemiBold | 1.3 | Card titles, modal headers |
| `TypographyManager.getHeadlineMedium()` | 20.0 | SemiBold | 1.3 | Dialog titles, section headers |
| `TypographyManager.getHeadlineSmall()` | 18.0 | Medium | 1.35 | Subsection headers |
| `TypographyManager.getTitleLarge()` | 16.0 | SemiBold | 1.4 | List item titles |
| `TypographyManager.getTitleMedium()` | 14.0 | SemiBold | 1.4 | Form section headers |
| `TypographyManager.getBodyLarge()` | 16.0 | Regular | 1.5 | Primary body text |
| `TypographyManager.getBodyMedium()` | 14.0 | Regular | 1.5 | Standard body text, descriptions |
| `TypographyManager.getBodySmall()` | 12.0 | Regular | 1.5 | Secondary notes, subtitles |
| `TypographyManager.getButtonText()` | 15.0 | SemiBold | 1.0 | Action buttons |
| `TypographyManager.getInputText()` | 14.0 | Regular | 1.0 | Form input fields |
| `TypographyManager.getCaption()` | 12.0 | Light | 1.0 | Captions, footnotes |

---

## 3. SPACING & DIMENSIONS

Centralized in `lib/core/managers/spacing_manager.dart` and `lib/core/managers/dimension_manager.dart`.

### Spacing Tokens
```dart
SpacingManager.xxs       // 2.0
SpacingManager.xs        // 4.0
SpacingManager.sm        // 8.0
SpacingManager.md        // 12.0
SpacingManager.lg        // 16.0
SpacingManager.xl        // 20.0
SpacingManager.xxl       // 24.0
SpacingManager.xxxl      // 32.0
SpacingManager.huge      // 40.0
SpacingManager.extraHuge // 48.0
SpacingManager.section   // 64.0
```

### Dimension Tokens
- **Button Heights:** Small: `36.0`, Medium: `48.0`, Large: `56.0`
- **Input Field Height:** `48.0`
- **Icon Sizes:** Small: `16.0`, Medium: `24.0`, Large: `32.0`, ExtraLarge: `48.0`
- **Avatar Sizes:** Small: `32.0`, Medium: `48.0`, Large: `64.0`
- **Touch Target Minimum:** `48.0`
- **Max Content Width (Desktop/Tablet):** `1200.0`

---

## 4. RADIUS & DURATIONS

### RadiusManager (`lib/core/managers/radius_manager.dart`)
- `small`: `4.0` (`RadiusManager.borderSmall`)
- `medium`: `8.0` (`RadiusManager.borderMedium`)
- `large`: `12.0` (`RadiusManager.borderLarge`)
- `extraLarge`: `16.0` (`RadiusManager.borderExtraLarge`)
- `rounded`: `24.0` (`RadiusManager.borderRounded`)
- `circular`: `999.0` (`RadiusManager.borderCircular`)

### DurationManager (`lib/core/managers/duration_manager.dart`)
- `fast`: `150ms` (Micro-interactions, ripple effects)
- `normal`: `250ms` (State transitions, page animations)
- `slow`: `350ms` (Modal sliders, drawer transitions)
- `toastDurationShort`: `2s`
- `toastDurationLong`: `4s`

---

## 5. ASSET & ICON MANAGEMENT

Centralized in `lib/core/managers/asset_manager.dart` and `lib/core/managers/icon_manager.dart`.

```dart
AssetManager.logoFav        // 'assets/images/logo/ims-fav.png'
AssetManager.imagesPath     // 'assets/images'
AssetManager.fontsPath      // 'assets/fonts'

IconManager.success         // Icons.check_circle_outline_rounded
IconManager.error           // Icons.error_outline_rounded
IconManager.warning         // Icons.warning_amber_rounded
IconManager.info            // Icons.info_outline_rounded
```

---

## 6. RESPONSIVE BREAKPOINTS & LAYOUT

Centralized in `lib/core/responsive/responsive_builder.dart` and `adaptive_layout.dart`.

### Breakpoints
- **Compact (Mobile):** `< 600 logical pixels`
- **Medium (Tablet Portrait):** `600 - 839 logical pixels`
- **Expanded (Tablet Landscape / Laptop):** `840 - 1199 logical pixels`
- **Large (Desktop / Ultra-Wide):** `>= 1200 logical pixels`

### Adaptive Conventions
1. Always wrap top-level page content in `AdaptiveLayout` or `ResponsiveBuilder`.
2. Ensure maximum content width of `1200px` on desktop displays to prevent stretched UI.
3. Forms must wrap inside `SingleChildScrollView` to prevent keyboard overflow in landscape orientation.

---

## 7. REUSABLE UI COMPONENTS

Located in `lib/core/widgets/`.

- `AppButton`: Supports `primary`, `secondary`, `outlined`, `text`, loading spinners, disabled state, icons.
- `AppTextField`: Standardized input decoration with custom label, error text, prefix/suffix icons.
- `AppLoader`: Adaptive loader utilizing `ColorManager.primary`.
- `AppToast`: Global feedback notification system supporting `showSuccess`, `showError`, `showWarning`, `showInfo`.
- `AppDialog`: Reusable modal dialog for confirmation and alerts.
- `AppEmptyState`: Placeholder layout for empty lists or zero-data screens.
- `AppErrorWidget`: Comprehensive error state widget with retry action.
- `AppNetworkImage`: `CachedNetworkImage` wrapper with loading placeholder and error handling.

---

## 8. PRACTICAL CODE EXAMPLE FOR DEVELOPERS

```dart
import 'package:flutter/material.dart';
import 'package:ims/core/managers/color_manager.dart';
import 'package:ims/core/managers/spacing_manager.dart';
import 'package:ims/core/managers/typography_manager.dart';
import 'package:ims/core/widgets/app_button.dart';
import 'package:ims/core/widgets/app_toast.dart';

class FeatureCardExample extends StatelessWidget {
  const FeatureCardExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(SpacingManager.lg),
      decoration: BoxDecoration(
        color: ColorManager.cardLight,
        borderRadius: RadiusManager.borderMedium,
        border: Border.all(color: ColorManager.borderLight),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Card Title',
            style: TypographyManager.getTitleLarge(color: ColorManager.black),
          ),
          const SizedBox(height: SpacingManager.sm),
          Text(
            'Descriptive body text using design system font size and weight.',
            style: TypographyManager.getBodyMedium(color: ColorManager.grey),
          ),
          const SizedBox(height: SpacingManager.md),
          AppButton(
            text: 'Action',
            onPressed: () {
              AppToast.showSuccess(context, 'Action completed!');
            },
          ),
        ],
      ),
    );
  }
}
```

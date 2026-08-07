# flutter_gradient_presets

[![Flutter Version](https://img.shields.io/badge/Flutter-%3E%3D1.17.0-blue.svg)](https://flutter.dev)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](https://opensource.org/licenses/MIT)
[![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS%20%7C%20Web%20%7C%20Desktop-orange.svg)](#)

**flutter_gradient_presets** is a premium, high-fidelity, and fully customizable gradient design system for Flutter. It includes 30+ stunning pre-designed gradient presets across 8 categories, interactive widget builders (`GradientButton`, `GradientCard`, `GradientContainer`), a dynamic color customizer, and a full developer sandbox.

---

## 📷 Preview

<p align="center">
  <img src="assets/gradient_presents.gif" alt="Gradient Presets Preview" width="320"/>
</p>

*A premium interactive gradient customizer showcasing automatic category filters, dynamic start/end color editors, border-radius controls, and live-updated widgets.*

---

## ✨ Features

- **🎨 8 Categorized Palette Groups**
  - Includes 32 beautiful handcrafted gradient presets sorted into: **Blue, Green, Red, Purple, Orange, Dark, Pastel, and Neon**.
- **🌈 Dynamic Color Customizer**
  - Features real-time customization of gradient start (Color 1) and end (Color 2) colors directly via an expandable slots menu.
- **⚡ Rainbow Palette Selector**
  - Includes an interactive palette containing 18 curated, vibrant colors to let you adjust or prototype gradients on-the-fly.
- **📦 Pre-integrated High-Fidelity Widgets**
  - **GradientButton**: Premium button with linear gradient fills, built-in InkWell ripple effect, and customizable corner radius.
  - **GradientCard**: Pre-styled container with title/subtitle templates and tap callbacks.
  - **GradientContainer**: Easy drop-in container for custom layouts styled with any gradient preset.
- **🧪 Interactive Sandbox**
  - Features a complete sandbox area where you can slide border radius values, swap active presets, and see live results instantly.

---

## 📦 Installation

Add `flutter_gradient_presets` to your `pubspec.yaml` dependencies:

```yaml
dependencies:
  flutter:
    sdk: flutter
  flutter_gradient_presets:
    path: ../flutter_gradient_presets # If using local path reference
```

Or from pub.dev (when published):

```yaml
dependencies:
  flutter_gradient_presets: ^0.0.1
```

---

## 🚀 Usage

Import the library in your Dart files:

```dart
import 'package:flutter_gradient_presets/flutter_gradient_presets.dart';
```

### 1. Using Predefined Presets
Apply predefined presets like `PurpleGradients.galaxy` or `BlueGradients.ocean` directly:

```dart
GradientContainer(
  preset: PurpleGradients.galaxy,
  width: 200,
  height: 100,
  child: const Center(
    child: Text('Galaxy Preset', style: TextStyle(color: Colors.white)),
  ),
)
```

### 2. GradientButton
Create a sleek button with custom borders and typography:

```dart
GradientButton(
  preset: BlueGradients.royal,
  text: 'Get Started',
  borderRadius: 12.0,
  onPressed: () {
    print('Button Tapped!');
  },
)
```

### 3. GradientCard
Add high-quality text and styling using a card configuration:

```dart
GradientCard(
  preset: OrangeGradients.sunset,
  title: 'Special Offer',
  subtitle: 'Get 50% off for the first month',
  onTap: () {
    print('Card Tapped!');
  },
)
```

### 4. Categorized Collections & Extensions
Use `GradientCategory` and extensions to fetch lists of presets dynamically for sliders or category views:

```dart
// Retrieve presets belonging to the green category
List<GradientPreset> greenList = GradientCategory.green.presets;

// Retrieve user-friendly display name
String name = GradientCategory.pastel.displayName; // Returns "Pastel"
```

---

## 🛠️ API Reference

### `GradientPreset` Properties:
Represents a reusable gradient configuration model.

| Property | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `name` | `String` | Required | Display name of the preset. |
| `colors` | `List<Color>` | Required | Colors utilized in the gradient. |
| `begin` | `Alignment` | `Alignment.topLeft` | Starting direction of the gradient. |
| `end` | `Alignment` | `Alignment.bottomRight` | Ending direction of the gradient. |

---

### `GradientButton` Properties:
A custom filled button styled with a linear gradient.

| Property | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `text` | `String` | Required | The label text displayed on the button. |
| `preset` | `GradientPreset` | Required | The gradient preset styling the button. |
| `onPressed` | `VoidCallback?` | `null` | Tap callback handler. |
| `height` | `double` | `55.0` | Outer height of the button. |
| `width` | `double?` | `null` | Outer width of the button. |
| `borderRadius` | `double?` | `null` | Corner radius of the button (defaults to `18.0`). |
| `textStyle` | `TextStyle?` | `null` | Custom text style for the label. |

---

### `GradientCard` Properties:
A preconfigured content card with rounded corners and card layout.

| Property | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `preset` | `GradientPreset` | Required | The gradient preset styling the card background. |
| `title` | `String?` | `null` | Optional main title text. |
| `subtitle` | `String?` | `null` | Optional secondary description text. |
| `height` | `double` | `180.0` | Card height. |
| `width` | `double?` | `null` | Card width. |
| `child` | `Widget?` | `null` | Custom content layout. If provided, replaces title and subtitle layout. |
| `onTap` | `VoidCallback?` | `null` | Card click listener. |

---

### `GradientContainer` Properties:
A versatile decorator wrapper container styled with a custom gradient.

| Property | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `preset` | `GradientPreset` | Required | The gradient preset styling the container. |
| `width` | `double?` | `null` | Container width. |
| `height` | `double?` | `null` | Container height. |
| `padding` | `EdgeInsetsGeometry?` | `null` | Inner padding. |
| `margin` | `EdgeInsetsGeometry?` | `null` | Outer margin. |
| `borderRadius` | `BorderRadius?` | `null` | Custom container corner radius (defaults to `18.0`). |
| `alignment` | `AlignmentGeometry?` | `null` | Internal child alignment constraints. |
| `child` | `Widget?` | `null` | Content widget. |

---

## 📄 License

```lic
MIT License

Copyright (c) 2026 Excelsior Technologies

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

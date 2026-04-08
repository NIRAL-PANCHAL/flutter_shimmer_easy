# flutter_shimmer_easy

Wrap any widget with a shimmer/skeleton loading effect in one line.

Simple default:

```dart
ShimmerBox(child: YourWidget())
```

## Features

- One-line API: `ShimmerBox(child: ...)`
- Auto-sizes shimmer to child layout
- Easy disable: `ShimmerConfig(enabled: false)` or `ShimmerBox.loaded(...)`
- Built-in presets: `ShimmerConfig.dark`, `ShimmerConfig.soft`
- Custom direction: `ltr`, `rtl`, `ttb`, `btt`

## Getting started

Add the package:

```bash
flutter pub add flutter_shimmer_easy
```

Or manually in `pubspec.yaml`:

```yaml
dependencies:
  flutter_shimmer_easy: ^1.0.0
```

## Usage

```dart
import 'package:flutter_shimmer_easy/flutter_shimmer_easy.dart';

// Basic
ShimmerBox(child: MyWidget());

// Toggle shimmer with loading state
ShimmerBox(
  config: ShimmerConfig(enabled: isLoading),
  child: MyCard(),
);

// Disable shimmer completely
ShimmerBox.loaded(
  child: MyRealContent(),
);

// Customize style
ShimmerBox(
  config: ShimmerConfig(
    baseColor: const Color(0xFFE3F2FD),
    highlightColor: Colors.white,
    borderRadius: BorderRadius.circular(12),
    duration: const Duration(milliseconds: 1200),
    direction: ShimmerDirection.rtl,
  ),
  child: MyWidget(),
)
```

## Disable shimmer properly

Use one of these two patterns:

```dart
ShimmerBox(
  config: ShimmerConfig(enabled: false),
  child: MyWidget(),
);
```

or

```dart
ShimmerBox.loaded(child: MyWidget());
```

## ListView / listing usage

For lists, wrap each item widget with `ShimmerBox` (not the entire list):

```dart
ListView.builder(
  itemCount: items.length,
  itemBuilder: (_, index) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: ShimmerBox(
        config: ShimmerConfig(
          enabled: isLoading,
          borderRadius: BorderRadius.circular(12),
        ),
        child: MyListRow(item: items[index]),
      ),
    );
  },
);
```

## Notes for pub.dev

- Includes `LICENSE`, `README.md`, `CHANGELOG.md`, and tests.
- Includes an `example` app as recommended by pub.dev.

---

Maintained by Niral.

For support, questions, or issue reports, contact:
`niralappdeveloper@gmail.com`

Happy coding!

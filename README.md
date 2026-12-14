# Adwaitter_Icons

[![License: BSD-3-Clause](https://img.shields.io/badge/Code%20License-BSD_3--Clause-blue.svg)](https://github.com/CarrsterX/Adwaitter_Icons/blob/alpha/LICENSE)
[![Icon Assets: LGPL-3.0 / CC-BY-SA-3.0](https://img.shields.io/badge/Icon%20Assets-LGPL--3.0%20%7C%20CC--BY--SA--3.0-green.svg)](https://github.com/CarrsterX/Adwaitter_Icons/blob/alpha/THIRD_PARTY_NOTICES.md)
[![Platform](https://img.shields.io/badge/Platform-Linux%20%7C%20Windows%20%7C%20Android%20%7C%20iOS%20%7C%20macOS%20%7C%20Web-blue)](https://flutter.dev)
[![Ko-fi](https://img.shields.io/badge/Ko--fi-Support%20the%20project-FF5E5B?logo=ko-fi&logoColor=white)](https://ko-fi.com/carrster)

Official **GNOME Adwaita Symbolic & Full-Color Icons** for Flutter with zero external dependencies, compatible with `adwaitter`, `libadwaitter`, Material, and Cupertino across Linux, Android, iOS, macOS, Windows, and Web/WASM.

## Features

- **645 Symbolic Icons (`AdwIcons`)**: Monochrome vector glyphs packaged as standard Flutter `IconData` constants (`AdwaitaIcons.ttf`), fully compatible with Flutter icon font tree-shaking.
- **71 Full-Color Icons (`AdwFullColorIcons` + `AdwFullColorIcon`)**: Pre-rendered 128×128 PNG assets covering XDG `devices`, `mimetypes`, `places`, and `status` categories with zero SVG runtime dependencies.
- **Dynamic XDG Lookup**: Resolve full-color icons by standard XDG icon name via `AdwFullColorIcons.byName('text-x-generic')`.

## Installation

```yaml
dependencies:
  adwaitter_icons: ^1.0.0-alpha
```

## Usage

### Symbolic Icons

```dart
import 'package:adwaitter_icons/adwaitter_icons.dart';
import 'package:flutter/widgets.dart';

const icon = Icon(
  AdwIcons.folder_symbolic,
  size: 24,
);
```

### Full-Color Icons

```dart
import 'package:adwaitter_icons/adwaitter_icons.dart';
import 'package:flutter/widgets.dart';

const folder = AdwFullColorIcon(
  AdwFullColorIcons.folder,
  size: 48,
);

// Dynamic lookup by XDG icon name
final mimeIcon = AdwFullColorIcons.byName('text-x-generic');
```

## Related Packages & Example App

- **[Libadwaitter](https://github.com/CarrsterX/Libadwaitter)**: Full GNOME, Windows, Android & Web integration suite (`Adwaitter` + native platform bridges + 6 pre-built universal GNOME views).
- **[Adwaitter](https://github.com/CarrsterX/Adwaitter)**: Pure-Flutter cross-platform GNOME Adwaita UI widget library and design system.
- **Example App (`Adwaitter Demo`)**: The interactive demo app showcasing `adwaitter_icons`, all `adwaitter` widgets, and pre-built views is hosted in the [`libadwaitter` repository (`example/`)](https://github.com/CarrsterX/Libadwaitter/tree/alpha/example).

## ❤️ Support the Project

Adwaitter_Icons is part of the Libadwaitter ecosystem, built out of passion for Linux, GNOME, and helping the Flutter community. While this project is free and open source, any support goes a long way toward keeping development active and maintaining the ecosystem across all platforms.

[![Ko-fi](https://img.shields.io/badge/Ko--fi-Support%20the%20project-FF5E5B?logo=ko-fi&logoColor=white)](https://ko-fi.com/carrster)

## License

- **Dart Package Code (`lib/`)**: Licensed under the **BSD 3-Clause License (`BSD-3-Clause`)**. See [`LICENSE`](https://github.com/CarrsterX/Adwaitter_Icons/blob/alpha/LICENSE).
- **GNOME Adwaita Icon Assets (`assets/fonts/AdwaitaIcons.ttf`, `assets/fullcolor/`)**: Upstream GNOME Adwaita Icon Theme assets remain licensed under **LGPL-3.0-or-later OR CC-BY-SA-3.0** (Copyright © GNOME Project / GNOME Design Team). See [`THIRD_PARTY_NOTICES.md`](https://github.com/CarrsterX/Adwaitter_Icons/blob/alpha/THIRD_PARTY_NOTICES.md) for attribution requirements.

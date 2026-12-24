## 1.0.0-alpha.30

- Removed demo-specific `adw_widget_icons.dart` (moved to `example/lib/demo_icons.dart` as `DemoWidgetIcon`/`DemoIconType`).
- Removed experimental `adw_icon_names.dart` and `AdwIcon.systemResolver` hook to keep `adwaitter_icons` focused on upstream Adwaita icons.

## 1.0.0-alpha.29

- Added XDG symbolic icon reverse lookup map (`adw_icon_names.dart`) and global `AdwIcon.systemResolver` hook for optional host OS icon-theme integration.

## 1.0.0-alpha.28

- Added Spanish folder name recognition (with and without accents) in `AdwFullColorIcons.forFileName(...)` (`documentos`, `descargas`, `musica`/`música`, `imagenes`/`imágenes`/`fotos`, `videos`/`vídeos`/`peliculas`/`películas`, `proyectos`, `plantillas`, `publico`/`público`, `escritorio`).

## 1.0.0-alpha.27

- Version bump to align with `adwaitter` and `libadwaitter` `1.0.0-alpha.27`.

## 1.0.0-alpha.26

- Version bump to align with `adwaitter` and `libadwaitter` `1.0.0-alpha.26`.

## 1.0.0-alpha.25

- Fixed symbolic icon fallback colors in `AdwWidgetIcon` and `adw_symbolic_icons.dart` to use `resolveAdwIconColor(context)`.
- Added `AdwFullColorIcons.forFileName(...)` to resolve XDG folders, symlinks, and common file extensions.

## 1.0.0-alpha.24

- Version bump to align with `adwaitter` and `libadwaitter` `1.0.0-alpha.24`.

## 1.0.0-alpha.23

* Aligned version with `adwaitter` and `libadwaitter` (`1.0.0-alpha.23`).

## 1.0.0-alpha.22

* Aligned version with `adwaitter` and `libadwaitter` (`1.0.0-alpha.22`).

## 1.0.0-alpha.21

* Aligned version with `adwaitter` and `libadwaitter` (`1.0.0-alpha.21`).

## 1.0.0-alpha.20

* Aligned version with `adwaitter` and `libadwaitter` (`1.0.0-alpha.20`).

## 1.0.0-alpha.19

* Aligned version with `adwaitter` and `libadwaitter` (`1.0.0-alpha.19`).

## 1.0.0-alpha.18

* Aligned version with `adwaitter` and `libadwaitter` (`1.0.0-alpha.18`).

## 1.0.0-alpha.17

* Aligned version with `adwaitter` and `libadwaitter` (`1.0.0-alpha.17`).

## 1.0.0-alpha.16

* Aligned version with `adwaitter` and `libadwaitter` (`1.0.0-alpha.16`).

## 1.0.0-alpha.15

* Aligned version with `adwaitter` and `libadwaitter` (`1.0.0-alpha.15`).

## 1.0.0-alpha.14

* Aligned version with `adwaitter` and `libadwaitter` (`1.0.0-alpha.14`).

## 1.0.0-alpha.13

* Aligned version with `adwaitter` and `libadwaitter` (`1.0.0-alpha.13`).

## 1.0.0-alpha.12

* Aligned version with `adwaitter` and `libadwaitter` (`1.0.0-alpha.12`).

## 1.0.0-alpha.11

* Added full `dartdoc` documentation with paginated categories (`Symbolic Icons`, `Full-Color Icons`) and topic pages (`doc/symbolic_icons.md`, `doc/fullcolor_icons.md`), passing `dart doc --validate-links` with 0 warnings and 0 errors.
* Documented all 71 `AdwFullColorIcons` constants, `AdwFullColorIconData` (with value equality `==`/`hashCode`/`toString`), and `AdwFullColorIcon`.
* Removed legacy duplicate barrel `lib/libadwaitter_icons.dart` and updated `tool/generate.js` and `README.md`.

## 1.0.0-alpha.10

* Aligned version with `adwaitter` and `libadwaitter` (`1.0.0-alpha.10`).

## 1.0.0-alpha.9

* Added 71 official GNOME Adwaita full-color icons (`AdwFullColorIcons` + `AdwFullColorIcon` widget) pre-rendered as 128×128 PNG assets with zero external dependencies and full Web/WASM compatibility.
* Added widget tests for `AdwIcons` and `AdwFullColorIcon`.

## 1.0.0-alpha.8

* Added minimal package example (`example/lib/main.dart`) and aligned version with `adwaitter` and `libadwaitter`.
* Verified full Web and WebAssembly (WASM) compatibility with icon font tree-shaking.

## 1.0.0-alpha.7

* Aligned version with `adwaitter` and `libadwaitter` (`1.0.0-alpha.7`).
* Verified full Web and WebAssembly (WASM) compatibility with icon font tree-shaking.

## 0.1.0-dev.1

* Initial development release of `adwaitter_icons` with GNOME Adwaita symbolic icon font (`AdwaitaIcons.ttf`) and Dart icon constants.

import 'package:flutter/widgets.dart';

import 'adw_icon_names.dart';

/// Optional hook allowing host packages (such as `libadwaitter`) to resolve
/// symbolic [AdwIcon] widgets from the operating system icon theme instead of
/// the bundled `AdwaitaIcons` font.
///
/// Returning `null` falls back to rendering the bundled `AdwaitaIcons` glyph.
typedef AdwIconResolver = Widget? Function(
  BuildContext context,
  String iconName, {
  double? size,
  Color? color,
  required Widget fallback,
});

/// Appearance mode for symbolic Adwaita icons.
enum AdwIconMode {
  /// Automatically resolves from the nearest [IconTheme], falling back to
  /// platform brightness (`MediaQuery.maybePlatformBrightnessOf`).
  auto,

  /// Enforces dark foreground (`#2E3436`) for light surfaces.
  light,

  /// Enforces light foreground (`#FFFFFF`) for dark surfaces.
  dark,
}

/// Standard GNOME Adwaita symbolic icon foreground colors.
abstract final class AdwIconColors {
  /// Symbolic icon foreground for light mode (`#2E3436`).
  static const Color lightForeground = Color(0xFF2E3436);

  /// Symbolic icon foreground for dark mode (`#FFFFFF`).
  static const Color darkForeground = Color(0xFFFFFFFF);
}

/// Resolves the effective symbolic icon color from [color], [mode], the nearest
/// [IconTheme], or [MediaQuery.maybePlatformBrightnessOf].
Color resolveAdwIconColor(
  BuildContext context, {
  Color? color,
  AdwIconMode mode = AdwIconMode.auto,
  Color lightColor = AdwIconColors.lightForeground,
  Color darkColor = AdwIconColors.darkForeground,
}) {
  if (color != null) return color;
  switch (mode) {
    case AdwIconMode.light:
      return lightColor;
    case AdwIconMode.dark:
      return darkColor;
    case AdwIconMode.auto:
      final inherited =
          context.dependOnInheritedWidgetOfExactType<IconTheme>()?.data.color;
      if (inherited != null) return inherited;
      final brightness = MediaQuery.maybePlatformBrightnessOf(context);
      return brightness == Brightness.dark ? darkColor : lightColor;
  }
}

/// Theme-aware symbolic Adwaita [Icon] wrapper with explicit [AdwIcon.light],
/// [AdwIcon.dark], and automatic [AdwIcon] constructors.
class AdwIcon extends StatelessWidget {
  /// Optional global resolver for delegating symbolic icons to a host OS icon
  /// theme bridge (e.g. `AdwSystemIcon` on Linux and Windows).
  static AdwIconResolver? systemResolver;

  final IconData icon;
  final double? size;
  final Color? color;
  final AdwIconMode mode;
  final Color lightColor;
  final Color darkColor;
  final String? semanticLabel;
  final TextDirection? textDirection;

  const AdwIcon(
    this.icon, {
    super.key,
    this.size,
    this.color,
    this.mode = AdwIconMode.auto,
    this.lightColor = AdwIconColors.lightForeground,
    this.darkColor = AdwIconColors.darkForeground,
    this.semanticLabel,
    this.textDirection,
  });

  /// Symbolic icon explicitly styled for light surfaces.
  const AdwIcon.light(
    this.icon, {
    super.key,
    this.size,
    this.color,
    this.lightColor = AdwIconColors.lightForeground,
    this.darkColor = AdwIconColors.darkForeground,
    this.semanticLabel,
    this.textDirection,
  }) : mode = AdwIconMode.light;

  /// Symbolic icon explicitly styled for dark surfaces.
  const AdwIcon.dark(
    this.icon, {
    super.key,
    this.size,
    this.color,
    this.lightColor = AdwIconColors.lightForeground,
    this.darkColor = AdwIconColors.darkForeground,
    this.semanticLabel,
    this.textDirection,
  }) : mode = AdwIconMode.dark;

  @override
  Widget build(BuildContext context) {
    final resolvedSize = size ?? IconTheme.of(context).size;
    final resolvedColor = resolveAdwIconColor(
      context,
      color: color,
      mode: mode,
      lightColor: lightColor,
      darkColor: darkColor,
    );
    final fallback = Icon(
      icon,
      size: resolvedSize,
      color: resolvedColor,
      semanticLabel: semanticLabel,
      textDirection: textDirection,
    );
    final resolver = systemResolver;
    if (resolver != null) {
      final iconName = adwIconNameOf(icon);
      if (iconName != null) {
        final resolved = resolver(
          context,
          iconName,
          size: resolvedSize,
          color: resolvedColor,
          fallback: fallback,
        );
        if (resolved != null) {
          return resolved;
        }
      }
    }
    return fallback;
  }
}

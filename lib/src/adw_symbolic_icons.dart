import 'package:flutter/widgets.dart';

import 'adw_themed_icons.dart';

/// Symbolic sidebar toggle / split-view icon matching GNOME's
/// `sidebar-show-symbolic.svg` with a translucent inner sidebar pane.
class AdwSidebarIcon extends StatelessWidget {
  final double? size;
  final Color? color;
  final bool isEnd;
  final AdwIconMode mode;

  const AdwSidebarIcon({
    super.key,
    this.size,
    this.color,
    this.isEnd = false,
    this.mode = AdwIconMode.auto,
  });

  @override
  Widget build(BuildContext context) {
    final iconTheme = IconTheme.of(context);
    final resolvedSize = size ?? iconTheme.size ?? 16.0;
    final resolvedColor =
        resolveAdwIconColor(context, color: color, mode: mode);

    final fallback = SizedBox(
      width: resolvedSize,
      height: resolvedSize,
      child: CustomPaint(
        painter: _AdwSidebarIconPainter(
          color: resolvedColor,
          isEnd: isEnd,
        ),
      ),
    );
    final resolver = AdwIcon.systemResolver;
    if (resolver != null) {
      final resolved = resolver(
        context,
        isEnd ? 'sidebar-show-right-symbolic' : 'sidebar-show-symbolic',
        size: resolvedSize,
        color: resolvedColor,
        fallback: fallback,
      );
      if (resolved != null) {
        return resolved;
      }
    }
    return fallback;
  }
}

class _AdwSidebarIconPainter extends CustomPainter {
  final Color color;
  final bool isEnd;

  const _AdwSidebarIconPainter({
    required this.color,
    required this.isEnd,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.shortestSide;
    final u = s / 16.0;
    final strokeWidth =
        s <= 24.0 ? (s * 0.125).clamp(1.8, 2.5) : (s * 0.0625).clamp(2.5, 8.2);
    final thinStroke =
        s <= 24.0 ? (s * 0.085).clamp(1.2, 1.9) : (s * 0.046).clamp(2.0, 6.0);

    final fillPaint = Paint()
      ..color = color.withValues(alpha: 0.25)
      ..style = PaintingStyle.fill;

    final strokePaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final thinPaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = thinStroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final double dividerX = isEnd ? 9.5 * u : 6.5 * u;
    final RRect sidebarPane = isEnd
        ? RRect.fromRectAndCorners(
            Rect.fromLTRB(dividerX, 2.0 * u, 15.0 * u, 14.0 * u),
            topRight: Radius.circular(2.0 * u),
            bottomRight: Radius.circular(2.0 * u),
          )
        : RRect.fromRectAndCorners(
            Rect.fromLTRB(1.0 * u, 2.0 * u, dividerX, 14.0 * u),
            topLeft: Radius.circular(2.0 * u),
            bottomLeft: Radius.circular(2.0 * u),
          );
    canvas.drawRRect(sidebarPane, fillPaint);

    final frame = RRect.fromRectAndRadius(
      Rect.fromLTRB(1.0 * u, 2.0 * u, 15.0 * u, 14.0 * u),
      Radius.circular(2.0 * u),
    );
    canvas.drawRRect(frame, strokePaint);
    canvas.drawLine(
      Offset(dividerX, 2.0 * u),
      Offset(dividerX, 14.0 * u),
      thinPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _AdwSidebarIconPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.isEnd != isEnd;
}

/// Symbolic `window-new-symbolic` icon matching GNOME Adwaita's SVG geometry.
class AdwWindowNewIcon extends StatelessWidget {
  final double? size;
  final Color? color;

  const AdwWindowNewIcon({
    super.key,
    this.size,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final iconTheme = IconTheme.of(context);
    final resolvedSize = size ?? iconTheme.size ?? 16.0;
    final resolvedColor = resolveAdwIconColor(context, color: color);
    return SizedBox(
      width: resolvedSize,
      height: resolvedSize,
      child: CustomPaint(
        painter: _AdwWindowNewIconPainter(color: resolvedColor),
      ),
    );
  }
}

class _AdwWindowNewIconPainter extends CustomPainter {
  final Color color;

  const _AdwWindowNewIconPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final u = size.width / 16.0;
    canvas.save();
    canvas.scale(u, u);
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final frame = Path()
      ..moveTo(3, 0)
      ..cubicTo(1.355469, 0, 0, 1.355469, 0, 3)
      ..lineTo(0, 11)
      ..cubicTo(0, 12.644531, 1.355469, 14, 3, 14)
      ..lineTo(6, 14)
      ..cubicTo(6.550781, 14, 7, 13.550781, 7, 13)
      ..cubicTo(7, 12.449219, 6.550781, 12, 6, 12)
      ..lineTo(3, 12)
      ..cubicTo(2.429688, 12, 2, 11.570312, 2, 11)
      ..lineTo(2, 5)
      ..cubicTo(2, 4.445312, 2.445312, 4, 3, 4)
      ..lineTo(13, 4)
      ..cubicTo(13.554688, 4, 14, 4.445312, 14, 5)
      ..lineTo(14, 8)
      ..cubicTo(14, 8.550781, 14.449219, 9, 15, 9)
      ..cubicTo(15.550781, 9, 16, 8.550781, 16, 8)
      ..lineTo(16, 3)
      ..cubicTo(16, 1.355469, 14.644531, 0, 13, 0)
      ..close();
    canvas.drawPath(frame, paint);

    final plus = Path()
      ..moveTo(11, 8)
      ..lineTo(11, 11)
      ..lineTo(8, 11)
      ..lineTo(8, 13)
      ..lineTo(11, 13)
      ..lineTo(11, 16)
      ..lineTo(13, 16)
      ..lineTo(13, 13)
      ..lineTo(16, 13)
      ..lineTo(16, 11)
      ..lineTo(13, 11)
      ..lineTo(13, 8)
      ..close();
    canvas.drawPath(plus, paint);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _AdwWindowNewIconPainter oldDelegate) =>
      oldDelegate.color != color;
}

/// Symbolic `view-grid-symbolic` icon matching GNOME Adwaita's SVG geometry.
class AdwViewGridIcon extends StatelessWidget {
  final double? size;
  final Color? color;

  const AdwViewGridIcon({
    super.key,
    this.size,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final iconTheme = IconTheme.of(context);
    final resolvedSize = size ?? iconTheme.size ?? 16.0;
    final resolvedColor = resolveAdwIconColor(context, color: color);
    final fallback = SizedBox(
      width: resolvedSize,
      height: resolvedSize,
      child: CustomPaint(
        painter: _AdwViewGridIconPainter(color: resolvedColor),
      ),
    );
    final resolver = AdwIcon.systemResolver;
    if (resolver != null) {
      final resolved = resolver(
        context,
        'view-grid-symbolic',
        size: resolvedSize,
        color: resolvedColor,
        fallback: fallback,
      );
      if (resolved != null) {
        return resolved;
      }
    }
    return fallback;
  }
}

class _AdwViewGridIconPainter extends CustomPainter {
  final Color color;

  const _AdwViewGridIconPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final u = size.width / 16.0;
    canvas.save();
    canvas.scale(u, u);
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;
    const r = Radius.circular(1.0);
    canvas.drawRRect(
        RRect.fromRectAndRadius(const Rect.fromLTWH(1, 1, 6, 6), r), paint);
    canvas.drawRRect(
        RRect.fromRectAndRadius(const Rect.fromLTWH(9, 1, 6, 6), r), paint);
    canvas.drawRRect(
        RRect.fromRectAndRadius(const Rect.fromLTWH(1, 9, 6, 6), r), paint);
    canvas.drawRRect(
        RRect.fromRectAndRadius(const Rect.fromLTWH(9, 9, 6, 6), r), paint);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _AdwViewGridIconPainter oldDelegate) =>
      oldDelegate.color != color;
}

/// Symbolic `tab-new-symbolic` icon matching GNOME Adwaita's SVG geometry.
class AdwTabNewIcon extends StatelessWidget {
  final double? size;
  final Color? color;

  const AdwTabNewIcon({
    super.key,
    this.size,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final iconTheme = IconTheme.of(context);
    final resolvedSize = size ?? iconTheme.size ?? 16.0;
    final resolvedColor = resolveAdwIconColor(context, color: color);
    return SizedBox(
      width: resolvedSize,
      height: resolvedSize,
      child: CustomPaint(
        painter: _AdwTabNewIconPainter(color: resolvedColor),
      ),
    );
  }
}

class _AdwTabNewIconPainter extends CustomPainter {
  final Color color;

  const _AdwTabNewIconPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final u = size.width / 16.0;
    canvas.save();
    canvas.scale(u, u);
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final frame = Path()
      ..fillType = PathFillType.evenOdd
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(0, 0, 16, 16), const Radius.circular(3.0)))
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(2, 2, 12, 12), const Radius.circular(1.0)));
    canvas.drawPath(frame, paint);

    final plus = Path()
      ..moveTo(7, 4)
      ..lineTo(7, 7)
      ..lineTo(4, 7)
      ..lineTo(4, 9)
      ..lineTo(7, 9)
      ..lineTo(7, 12)
      ..lineTo(9, 12)
      ..lineTo(9, 9)
      ..lineTo(12, 9)
      ..lineTo(12, 7)
      ..lineTo(9, 7)
      ..lineTo(9, 4)
      ..close();
    canvas.drawPath(plus, paint);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _AdwTabNewIconPainter oldDelegate) =>
      oldDelegate.color != color;
}

/// Symbolic audio / muted indicator icon.
class AdwAudioIndicatorIcon extends StatelessWidget {
  final bool isMuted;
  final double? size;
  final Color? color;

  const AdwAudioIndicatorIcon({
    super.key,
    this.isMuted = false,
    this.size,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final iconTheme = IconTheme.of(context);
    final resolvedSize = size ?? iconTheme.size ?? 16.0;
    final resolvedColor = resolveAdwIconColor(context, color: color);
    return SizedBox(
      width: resolvedSize,
      height: resolvedSize,
      child: CustomPaint(
        painter: _AdwAudioIndicatorIconPainter(
          isMuted: isMuted,
          color: resolvedColor,
        ),
      ),
    );
  }
}

class _AdwAudioIndicatorIconPainter extends CustomPainter {
  final bool isMuted;
  final Color color;

  const _AdwAudioIndicatorIconPainter({
    required this.isMuted,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final u = size.width / 16.0;
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.7 * u
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final speaker = Path()
      ..moveTo(2.0 * u, 6.2 * u)
      ..lineTo(4.5 * u, 6.2 * u)
      ..lineTo(8.0 * u, 3.0 * u)
      ..lineTo(8.0 * u, 13.0 * u)
      ..lineTo(4.5 * u, 9.8 * u)
      ..lineTo(2.0 * u, 9.8 * u)
      ..close();
    canvas.drawPath(speaker, paint);
    if (isMuted) {
      canvas.drawLine(
          Offset(10.5 * u, 6.0 * u), Offset(14.0 * u, 10.0 * u), paint);
      canvas.drawLine(
          Offset(14.0 * u, 6.0 * u), Offset(10.5 * u, 10.0 * u), paint);
    } else {
      canvas.drawLine(
          Offset(11.0 * u, 8.0 * u), Offset(14.2 * u, 8.0 * u), paint);
      canvas.drawLine(
          Offset(11.0 * u, 4.5 * u), Offset(13.5 * u, 3.2 * u), paint);
      canvas.drawLine(
          Offset(11.0 * u, 11.5 * u), Offset(13.5 * u, 12.8 * u), paint);
    }
  }

  @override
  bool shouldRepaint(covariant _AdwAudioIndicatorIconPainter oldDelegate) =>
      oldDelegate.isMuted != isMuted || oldDelegate.color != color;
}

/// Symbolic search-folder icon matching GNOME Files.
class AdwSearchFolderIcon extends StatelessWidget {
  final double? size;
  final Color? color;

  const AdwSearchFolderIcon({
    super.key,
    this.size,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final iconTheme = IconTheme.of(context);
    final resolvedSize = size ?? iconTheme.size ?? 19.0;
    final resolvedColor = resolveAdwIconColor(context, color: color);
    return SizedBox(
      width: resolvedSize,
      height: resolvedSize,
      child: CustomPaint(
        painter: _AdwSearchFolderIconPainter(color: resolvedColor),
      ),
    );
  }
}

class _AdwSearchFolderIconPainter extends CustomPainter {
  final Color color;

  const _AdwSearchFolderIconPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width / 16.0;
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.45 * s
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final folder = Path()
      ..moveTo(7.1 * s, 12.8 * s)
      ..lineTo(3.0 * s, 12.8 * s)
      ..quadraticBezierTo(2.0 * s, 12.8 * s, 2.0 * s, 11.8 * s)
      ..lineTo(2.0 * s, 3.8 * s)
      ..quadraticBezierTo(2.0 * s, 2.8 * s, 3.0 * s, 2.8 * s)
      ..lineTo(6.2 * s, 2.8 * s)
      ..lineTo(7.7 * s, 4.4 * s)
      ..lineTo(12.8 * s, 4.4 * s)
      ..quadraticBezierTo(13.8 * s, 4.4 * s, 13.8 * s, 5.4 * s)
      ..lineTo(13.8 * s, 7.6 * s);
    canvas.drawPath(folder, paint);

    canvas.drawCircle(Offset(10.7 * s, 10.5 * s), 2.35 * s, paint);
    canvas.drawLine(
      Offset(12.4 * s, 12.2 * s),
      Offset(14.3 * s, 14.1 * s),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant _AdwSearchFolderIconPainter oldDelegate) =>
      oldDelegate.color != color;
}

/// Symbolic `view-dual-symbolic` icon with a muted inner pane detail.
class AdwViewDualIcon extends StatelessWidget {
  final double? size;
  final Color? color;
  final Color? innerLineColor;

  const AdwViewDualIcon({
    super.key,
    this.size,
    this.color,
    this.innerLineColor,
  });

  @override
  Widget build(BuildContext context) {
    final iconTheme = IconTheme.of(context);
    final resolvedSize = size ?? iconTheme.size ?? 16.0;
    final resolvedColor = resolveAdwIconColor(context, color: color);
    final resolvedInner =
        innerLineColor ?? resolvedColor.withValues(alpha: 0.45);
    return SizedBox(
      width: resolvedSize,
      height: resolvedSize,
      child: CustomPaint(
        painter: _AdwViewDualIconPainter(
          foreground: resolvedColor,
          innerLineColor: resolvedInner,
        ),
      ),
    );
  }
}

class _AdwViewDualIconPainter extends CustomPainter {
  final Color foreground;
  final Color innerLineColor;

  const _AdwViewDualIconPainter({
    required this.foreground,
    required this.innerLineColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final u = size.shortestSide / 16.0;
    canvas.save();
    canvas.scale(u, u);
    final outerPath = Path()
      ..fillType = PathFillType.evenOdd
      ..addRRect(
        RRect.fromRectAndRadius(
          const Rect.fromLTRB(0, 1, 16, 15),
          const Radius.circular(3.0),
        ),
      )
      ..addRRect(
        RRect.fromRectAndRadius(
          const Rect.fromLTRB(2, 3, 7, 13),
          const Radius.circular(1.0),
        ),
      )
      ..addRRect(
        RRect.fromRectAndRadius(
          const Rect.fromLTRB(9, 3, 14, 13),
          const Radius.circular(1.0),
        ),
      );
    canvas.drawPath(outerPath, Paint()..color = foreground);

    final innerPaint = Paint()..color = innerLineColor;
    for (final rect in const [
      Rect.fromLTWH(3, 5, 3, 2),
      Rect.fromLTWH(10, 5, 3, 2),
      Rect.fromLTWH(3, 8, 3, 2),
      Rect.fromLTWH(10, 8, 3, 2),
    ]) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(rect, const Radius.circular(0.5)),
        innerPaint,
      );
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _AdwViewDualIconPainter oldDelegate) =>
      foreground != oldDelegate.foreground ||
      innerLineColor != oldDelegate.innerLineColor;
}

/// Symbolic `preferences-window-layout` icon matching Libadwaita's SVG.
class AdwPreferencesLayoutIcon extends StatelessWidget {
  final double? size;
  final Color? color;

  const AdwPreferencesLayoutIcon({
    super.key,
    this.size,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final iconTheme = IconTheme.of(context);
    final resolvedSize = size ?? iconTheme.size ?? 16.0;
    final resolvedColor = resolveAdwIconColor(context, color: color);
    return SizedBox(
      width: resolvedSize,
      height: resolvedSize,
      child: CustomPaint(
        painter: _AdwPreferencesLayoutPainter(color: resolvedColor),
      ),
    );
  }
}

class _AdwPreferencesLayoutPainter extends CustomPainter {
  final Color color;

  const _AdwPreferencesLayoutPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final sx = size.width / 16.0;
    final sy = size.height / 16.0;
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0 * sx
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    canvas.drawRRect(
      RRect.fromLTRBR(1 * sx, 1 * sy, 8 * sx, 6 * sy, Radius.circular(2 * sx)),
      paint,
    );
    canvas.drawRRect(
      RRect.fromLTRBR(
        11 * sx,
        1 * sy,
        15 * sx,
        6 * sy,
        Radius.circular(1.5 * sx),
      ),
      paint,
    );
    canvas.drawRRect(
      RRect.fromLTRBR(
        1 * sx,
        9 * sy,
        5 * sx,
        15 * sy,
        Radius.circular(1.5 * sx),
      ),
      paint,
    );
    canvas.drawRRect(
      RRect.fromLTRBR(
        8 * sx,
        9 * sy,
        15 * sx,
        15 * sy,
        Radius.circular(2.0885 * sx),
      ),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant _AdwPreferencesLayoutPainter oldDelegate) =>
      color != oldDelegate.color;
}

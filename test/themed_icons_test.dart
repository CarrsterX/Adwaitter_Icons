import 'package:adwaitter_icons/adwaitter_icons.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('AdwIcon.light and AdwIcon.dark resolve distinct foregrounds', (
    tester,
  ) async {
    await tester.pumpWidget(
      const Directionality(
        textDirection: TextDirection.ltr,
        child: Row(
          children: [
            AdwIcon.light(AdwIcons.help_contents_symbolic),
            AdwIcon.dark(AdwIcons.help_contents_symbolic),
          ],
        ),
      ),
    );

    final icons = tester.widgetList<Icon>(find.byType(Icon)).toList();
    expect(icons.length, 2);
    expect(icons[0].color, AdwIconColors.lightForeground);
    expect(icons[1].color, AdwIconColors.darkForeground);
  });

  testWidgets('AdwIcon auto resolves from IconTheme and MediaQuery brightness',
      (
    tester,
  ) async {
    await tester.pumpWidget(
      const Directionality(
        textDirection: TextDirection.ltr,
        child: IconTheme(
          data: IconThemeData(color: Color(0xFF123456)),
          child: AdwIcon(AdwIcons.document_open_symbolic),
        ),
      ),
    );
    expect(
      tester.widget<Icon>(find.byType(Icon)).color,
      const Color(0xFF123456),
    );

    await tester.pumpWidget(
      const MediaQuery(
        data: MediaQueryData(platformBrightness: Brightness.dark),
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: AdwIcon(AdwIcons.document_open_symbolic),
        ),
      ),
    );
    expect(
      tester.widget<Icon>(find.byType(Icon)).color,
      AdwIconColors.darkForeground,
    );
  });

  testWidgets('AdwSidebarIcon supports AdwIconMode.light and dark', (
    tester,
  ) async {
    await tester.pumpWidget(
      const Directionality(
        textDirection: TextDirection.ltr,
        child: Row(
          children: [
            AdwSidebarIcon(mode: AdwIconMode.light),
            AdwSidebarIcon(mode: AdwIconMode.dark),
          ],
        ),
      ),
    );
    expect(find.byType(AdwSidebarIcon), findsNWidgets(2));
  });
}

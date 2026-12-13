// The numbers the 10.1 and 10.2 slides quote, checked against real Flutter.
// If one of these fails after a Flutter upgrade, a slide is now wrong.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:list_playground/main.dart';

Widget app(Widget home) =>
    MaterialApp(debugShowCheckedModeBanner: false, home: home);

void main() {
  // A Pixel-sized screen: 1080 x 2400 at 2.625, as in the deck renders.
  setUp(() {
    final view =
        TestWidgetsFlutterBinding.instance.platformDispatcher.views.first;
    view.physicalSize = const Size(1080, 2400);
    view.devicePixelRatio = 2.625;
  });
  tearDown(() {
    final view =
        TestWidgetsFlutterBinding.instance.platformDispatcher.views.first;
    view.resetPhysicalSize();
    view.resetDevicePixelRatio();
  });

  testWidgets('10.1 P1 -- every row is as wide as the list', (tester) async {
    await tester.pumpWidget(app(const ListViewScreen()));
    final row = tester.getSize(find.byType(Container).first);
    expect(row.width, tester.getSize(find.byType(ListView)).width);
  });

  testWidgets('10.1 P4 -- .builder builds 19 of 1000 rows', (tester) async {
    final built = <String>[];
    final old = debugPrint;
    debugPrint = (String? m, {int? wrapWidth}) => built.add(m ?? '');
    await tester.pumpWidget(app(const BuilderScreen()));
    debugPrint = old;
    expect(built.length, 19);
    expect(built.last, 'built row 19');
  });

  testWidgets('10.1 P5 -- dividers go between rows', (tester) async {
    await tester.pumpWidget(app(const SeparatedScreen()));
    expect(tester.getSize(find.byType(Divider).first).height, 16);
  });

  testWidgets('10.1 P7 -- Expanded gives the list a height', (tester) async {
    await tester.pumpWidget(app(const TitleAboveScreen()));
    expect(tester.takeException(), isNull);
    expect(find.text('My Contacts'), findsOneWidget);
  });

  testWidgets('10.2 P1 -- a tile with a subtitle is 72 tall', (tester) async {
    await tester.pumpWidget(app(const TileScreen()));
    expect(tester.getSize(find.byType(ListTile).first).height, 72);
  });

  testWidgets('10.2 P2 -- the measured heights', (tester) async {
    await tester.pumpWidget(app(const TileSizesScreen()));
    final heights = tester
        .widgetList<ListTile>(find.byType(ListTile))
        .map((t) => tester.getSize(find.byWidget(t)).height)
        .take(6)
        .toList();
    // Tests draw text in a block font, so tiles whose height depends on how
    // text wraps (the long address, VisualDensity) measure differently from
    // the device. These four do not depend on the font.
    expect(heights[0], 72); // default
    expect(heights[2], greaterThanOrEqualTo(88)); // isThreeLine
    expect(heights[3], 64); // dense
    expect(heights[5], 80); // minTileHeight: 80
  });

  testWidgets('10.2 P4 -- selectedIndex picks one row', (tester) async {
    await tester.pumpWidget(app(const TileStateScreen()));
    await tester.tap(find.text('Payam Rezaei'));
    await tester.pump();
    final tiles = tester.widgetList<ListTile>(find.byType(ListTile)).toList();
    expect(tiles[1].selected, isTrue);
    expect(tiles[0].selected, isFalse);
    expect(tiles[2].enabled, isFalse);
  });
  testWidgets('10.2 P3 -- tileColor and shape make a card', (tester) async {
    await tester.pumpWidget(app(const TileCardScreen()));
    final tile = tester.widget<ListTile>(find.byType(ListTile).first);
    expect(tile.tileColor, Colors.amber.shade100);
    expect(tile.shape, isA<RoundedRectangleBorder>());
  });

  testWidgets('10.13 P4 -- itemExtent makes every row 60', (tester) async {
    final old = debugPrint;
    debugPrint = (String? m, {int? wrapWidth}) {};
    await tester.pumpWidget(app(const SpeedScreen()));
    debugPrint = old;
    expect(tester.getSize(find.byType(Padding).first).height, 60);
  });
}

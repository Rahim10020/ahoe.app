import 'package:ahoe_app/core/theme/app_icons.dart';
import 'package:ahoe_app/core/widgets/app_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';

const _themeColor = Color(0xFF112233);
const _customColor = Color(0xFF445566);

Future<SvgPicture> _pumpIcon(WidgetTester tester, AppIcon icon) async {
  await tester.pumpWidget(
    MaterialApp(
      home: Center(
        child: IconTheme(
          data: const IconThemeData(size: 20, color: _themeColor),
          child: icon,
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return tester.widget<SvgPicture>(find.byType(SvgPicture));
}

void main() {
  testWidgets('uses the ambient icon theme by default', (tester) async {
    final picture = await _pumpIcon(tester, const AppIcon(AppIcons.home));

    expect(tester.getSize(find.byType(AppIcon)), const Size.square(20));
    expect(
      picture.colorFilter,
      const ColorFilter.mode(_themeColor, BlendMode.srcIn),
    );
    expect(picture.excludeFromSemantics, isTrue);
  });

  testWidgets('explicit size, color and label win', (tester) async {
    final picture = await _pumpIcon(
      tester,
      const AppIcon(
        AppIcons.home,
        size: 32,
        color: _customColor,
        semanticLabel: 'Accueil',
      ),
    );

    expect(tester.getSize(find.byType(AppIcon)), const Size.square(32));
    expect(
      picture.colorFilter,
      const ColorFilter.mode(_customColor, BlendMode.srcIn),
    );
    expect(find.bySemanticsLabel('Accueil'), findsOneWidget);
  });

  testWidgets('icon files are bundled', (tester) async {
    final manifest = await AssetManifest.loadFromAssetBundle(rootBundle);
    final icons = manifest.listAssets().where(
      (asset) => asset.startsWith('assets/icons/'),
    );

    expect(icons, hasLength(63));
    expect(
      icons,
      containsAll([
        AppIcons.home,
        AppIcons.favoriteFilled,
        AppIcons.shower,
        AppIcons.borehole,
        AppIcons.well,
        AppIcons.motoParking,
        AppIcons.report,
        AppIcons.logout,
      ]),
    );
  });
}

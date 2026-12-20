import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Displays an icon from `AppIcons`, following the ambient [IconTheme].
///
/// Example: `AppIcon(AppIcons.home, semanticLabel: label)`.
class AppIcon extends StatelessWidget {
  const AppIcon(
    this.asset, {
    super.key,
    this.size,
    this.color,
    this.semanticLabel,
  });

  final String asset;
  final double? size;
  final Color? color;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final iconTheme = IconTheme.of(context);
    final effectiveSize = size ?? iconTheme.size;
    final effectiveColor = color ?? iconTheme.color;

    return SvgPicture.asset(
      asset,
      width: effectiveSize,
      height: effectiveSize,
      colorFilter: effectiveColor == null
          ? null
          : ColorFilter.mode(effectiveColor, BlendMode.srcIn),
      semanticsLabel: semanticLabel,
      excludeFromSemantics: semanticLabel == null,
    );
  }
}

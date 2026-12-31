import 'package:material_ui/material_ui.dart';

/// Responsive wrapper that constrains content width on tablets and web
/// while preserving edge-to-edge comfort on phones.
class TollResponsiveBody extends StatelessWidget {
  const TollResponsiveBody({
    super.key,
    required this.child,
    this.maxWidth = 680,
  });

  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: child,
      ),
    );
  }
}

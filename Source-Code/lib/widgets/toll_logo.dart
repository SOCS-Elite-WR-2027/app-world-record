import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

/// Professional geometric TollMate logo badge with a highway/toll arch icon.
class TollLogo extends StatelessWidget {
  const TollLogo({
    super.key,
    this.size = 96,
    this.showShadow = true,
  });

  final double size;
  final bool showShadow;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.navy700, AppColors.navy900],
        ),
        borderRadius: BorderRadius.circular(size * 0.28),
        border: Border.all(
          color: AppColors.white.withValues(alpha: 0.18),
          width: 1.5,
        ),
        boxShadow: showShadow
            ? [
                BoxShadow(
                  color: AppColors.navy900.withValues(alpha: 0.45),
                  blurRadius: 28,
                  offset: const Offset(0, 14),
                ),
              ]
            : null,
      ),
      child: CustomPaint(
        painter: _TollLogoPainter(),
      ),
    );
  }
}

class _TollLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final archPaint = Paint()
      ..color = AppColors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.085
      ..strokeCap = StrokeCap.round;

    // Toll gantry arch
    final archPath = Path()
      ..moveTo(w * 0.24, h * 0.72)
      ..lineTo(w * 0.24, h * 0.38)
      ..quadraticBezierTo(w * 0.5, h * 0.16, w * 0.76, h * 0.38)
      ..lineTo(w * 0.76, h * 0.72);
    canvas.drawPath(archPath, archPaint);

    // Crossbar
    final barPaint = Paint()
      ..color = AppColors.amberAccent
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.075
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(Offset(w * 0.18, h * 0.44), Offset(w * 0.82, h * 0.44), barPaint);

    // Perspective road lane divider dashes
    final lanePaint = Paint()
      ..color = AppColors.tealAccent
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.07
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(Offset(w * 0.5, h * 0.54), Offset(w * 0.5, h * 0.62), lanePaint);
    canvas.drawLine(Offset(w * 0.5, h * 0.70), Offset(w * 0.5, h * 0.76), lanePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

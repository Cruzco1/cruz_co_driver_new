import '../app_imports/app_imports.dart'; // Adjust path as needed

class DottedVerticalLine extends StatelessWidget {
  final double height;
  final Color? color; // Nullable to allow dynamic theme-based coloring
  final double thickness; // Customizable line thickness
  final double dashHeight; // Customizable dash height
  final double dashSpace; // Customizable space between dashes

  const DottedVerticalLine({
    Key? key,
    required this.height,
    this.color,
    this.thickness = 1.0, // Default thickness
    this.dashHeight = 5.0, // Default dash height
    this.dashSpace = 3.0, // Default dash space
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Use provided color or fall back to theme-based color
    final effectiveColor = color ??
        (Get.isDarkMode ? AppColors.WHITE_COLOR : AppColors.DARK_PRIMARY_COLOR);

    return CustomPaint(
      size: Size(thickness, height), // Use thickness for width
      painter: _DottedLinePainter(
        color: effectiveColor,
        dashHeight: dashHeight,
        dashSpace: dashSpace,
      ),
    );
  }
}

class _DottedLinePainter extends CustomPainter {
  final Color color;
  final double dashHeight;
  final double dashSpace;

  _DottedLinePainter({
    required this.color,
    required this.dashHeight,
    required this.dashSpace,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = size.width; // Use the thickness from size

    double startY = 0;
    while (startY < size.height) {
      canvas.drawLine(
        Offset(0, startY),
        Offset(0, startY + dashHeight),
        paint,
      );
      startY += dashHeight + dashSpace;
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

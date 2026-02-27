import '../app_imports/app_imports.dart';

class ExpandableStepItem extends StatefulWidget {
  final int index;
  final String title;
  final Widget content;
  final bool isLast;

  const ExpandableStepItem({
    super.key,
    required this.index,
    required this.title,
    required this.content,
    this.isLast = false,
  });

  @override
  State<ExpandableStepItem> createState() => _ExpandableStepItemState();
}

class _ExpandableStepItemState extends State<ExpandableStepItem> {
  bool _isExpanded = true;

  void _toggle() => setState(() => _isExpanded = !_isExpanded);

  @override
  Widget build(BuildContext context) {
    const double stepIndicatorWidth = 30;
    const double topLineHeight = 12;
    final double bottomLineHeight = _isExpanded ? 100 : 12;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: stepIndicatorWidth,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // ✅ Only show top line if NOT the first item
              (widget.index != 0)
                  ? DottedLine(height: topLineHeight)
                  : SizedBox(
                  height: topLineHeight), // invisible but keeps alignment

              // Circle Avatar
              CircleAvatar(
                radius: 14,
                backgroundColor: AppColors.PRIMARY_COLOR.withAlpha(100),
                child: Text('${widget.index + 1}',
                    style: const TextStyle(fontSize: 14)),
              ),

              // Bottom dotted line
              AnimatedSize(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
                child: !widget.isLast                    ? DottedLine(height: bottomLineHeight)
                    : vSizedBox(height: 0.0),
              ),
            ],
          ),        ),

        hSizedBox(width: 12.0),

        // Right side
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              InkWell(
                onTap: _toggle,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(widget.title,
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                          )),
                      Icon(_isExpanded ? Icons.expand_less : Icons.expand_more),
                    ],
                  ),
                ),
              ),
              AnimatedSize(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
                child: ConstrainedBox(
                  constraints: _isExpanded
                      ? const BoxConstraints()
                      : const BoxConstraints(maxHeight: 0),
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: widget.content,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Simple vertical dotted line painter widget
class DottedLine extends StatelessWidget {
  final Color color;
  final double height;
  final double dotHeight;
  final double spacing;

  const DottedLine({
    super.key,
    required this.height,
    this.color = Colors.grey,
    this.dotHeight = 4,
    this.spacing = 4,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 2,
      height: height,
      child: LayoutBuilder(
        builder: (_, constraints) {
          final count = (constraints.maxHeight / (dotHeight + spacing)).floor();
          return Column(
            children: List.generate(
              count,
                  (_) => Container(
                width: 2,
                height: dotHeight,
                color: color,
                margin: EdgeInsets.only(bottom: spacing),
              ),
            ),
          );
        },
      ),
    );
  }
}
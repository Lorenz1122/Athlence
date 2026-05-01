import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_theme.dart';

class TrackerProgressBarWidget extends StatefulWidget {
  final String label;
  final String sublabel;
  final double percent; // 0.0 to 1.0
  final Color fillColor;
  final String thumbEmoji;
  final Function(double) onChanged;

  const TrackerProgressBarWidget({
    super.key,
    required this.label,
    required this.sublabel,
    required this.percent,
    required this.fillColor,
    required this.thumbEmoji,
    required this.onChanged,
  });

  @override
  State<TrackerProgressBarWidget> createState() =>
      _TrackerProgressBarWidgetState();
}

class _TrackerProgressBarWidgetState extends State<TrackerProgressBarWidget> {
  // TODO: Replace with Riverpod/Bloc for production
  static const double _barHeight = 14.0;
  static const double _thumbSize = 34.0;

  @override
  Widget build(BuildContext context) {
    final displayPercent = (widget.percent * 100).round();

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppTheme.cardBorder, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Label row
          Row(
            children: [
              Text(
                widget.label,
                style: GoogleFonts.manrope(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.textPrimary,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                widget.sublabel,
                style: GoogleFonts.manrope(
                  fontSize: 12,
                  color: AppTheme.textSecondary,
                ),
              ),
              const Spacer(),
              Text(
                '$displayPercent%',
                style: GoogleFonts.manrope(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.primaryOrange,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Draggable progress bar
          LayoutBuilder(
            builder: (context, constraints) {
              final totalWidth = constraints.maxWidth;
              final thumbHalf = _thumbSize / 2;
              // Available track for thumb center: thumbHalf to totalWidth - thumbHalf
              final trackStart = thumbHalf;
              final trackEnd = totalWidth - thumbHalf;
              final trackLength = trackEnd - trackStart;

              // Thumb center x position
              final thumbCenterX = trackStart + widget.percent * trackLength;

              return GestureDetector(
                onHorizontalDragUpdate: (details) {
                  final RenderBox box = context.findRenderObject() as RenderBox;
                  final localPos = box.globalToLocal(details.globalPosition);
                  final rawPercent = (localPos.dx - trackStart) / trackLength;
                  final clamped = rawPercent.clamp(0.0, 1.0);
                  widget.onChanged(clamped);
                },
                onTapDown: (details) {
                  final rawPercent =
                      (details.localPosition.dx - trackStart) / trackLength;
                  final clamped = rawPercent.clamp(0.0, 1.0);
                  widget.onChanged(clamped);
                },
                child: SizedBox(
                  height: _thumbSize,
                  width: totalWidth,
                  child: Stack(
                    alignment: Alignment.centerLeft,
                    children: [
                      // Track background
                      Positioned(
                        left: 0,
                        right: 0,
                        top: (_thumbSize - _barHeight) / 2,
                        child: Container(
                          height: _barHeight,
                          decoration: BoxDecoration(
                            color: const Color(0xFF2A2A2A),
                            borderRadius: BorderRadius.circular(_barHeight / 2),
                          ),
                        ),
                      ),
                      // Fill
                      Positioned(
                        left: 0,
                        width: thumbCenterX,
                        top: (_thumbSize - _barHeight) / 2,
                        child: Container(
                          height: _barHeight,
                          decoration: BoxDecoration(
                            color: widget.fillColor,
                            borderRadius: BorderRadius.circular(_barHeight / 2),
                          ),
                        ),
                      ),
                      // Thumb
                      Positioned(
                        left: thumbCenterX - thumbHalf,
                        child: _ThumbWidget(emoji: widget.thumbEmoji),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _ThumbWidget extends StatelessWidget {
  final String emoji;
  const _ThumbWidget({required this.emoji});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 34,
      height: 34,
      decoration: BoxDecoration(
        color: const Color(0xFF2A2A2A),
        shape: BoxShape.circle,
        border: Border.all(color: AppTheme.primaryOrange, width: 2),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primaryOrange.withAlpha(77),
            blurRadius: 8,
            spreadRadius: 0,
          ),
        ],
      ),
      child: Center(child: Text(emoji, style: const TextStyle(fontSize: 16))),
    );
  }
}

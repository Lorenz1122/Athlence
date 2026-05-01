import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_theme.dart';

enum SportType { tableTennis, football, running }

class SportData {
  final SportType type;
  final String name;
  final Color neonColor;
  final String emoji;

  const SportData({
    required this.type,
    required this.name,
    required this.neonColor,
    required this.emoji,
  });
}

class AnalyseDragDropWidget extends StatefulWidget {
  final Function(SportType) onSportDropped;

  const AnalyseDragDropWidget({super.key, required this.onSportDropped});

  @override
  State<AnalyseDragDropWidget> createState() => _AnalyseDragDropWidgetState();
}

class _AnalyseDragDropWidgetState extends State<AnalyseDragDropWidget>
    with TickerProviderStateMixin {
  bool _isHovering = false;
  SportType? _hoveredSport;

  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  final List<SportData> _sports = const [
    SportData(
      type: SportType.tableTennis,
      name: 'Table Tennis',
      neonColor: Color(0xFF00FFCC),
      emoji: '🏓',
    ),
    SportData(
      type: SportType.football,
      name: 'Football',
      neonColor: Color(0xFF39FF14),
      emoji: '⚽',
    ),
    SportData(
      type: SportType.running,
      name: 'Running',
      neonColor: Color(0xFFFF6600),
      emoji: '🏃',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);
    _pulseAnimation = Tween<double>(begin: 0.95, end: 1.05).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  Color get _hoverColor {
    if (_hoveredSport == null) return AppTheme.primaryOrange;
    return _sports.firstWhere((s) => s.type == _hoveredSport).neonColor;
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        final h = constraints.maxHeight;
        final cx = w / 2;
        final cy = h / 2;

        // Radius for sport buttons around center
        final radius = (w < h ? w : h) * 0.42;

        // Positions: top-center, bottom-left, bottom-right (triangle)
        final positions = [
          Offset(cx, cy - radius), // Table Tennis — top
          Offset(
            cx - radius * 0.9,
            cy + radius * 0.6,
          ), // Football — bottom-left
          Offset(
            cx + radius * 0.9,
            cy + radius * 0.6,
          ), // Running — bottom-right
        ];

        return Stack(
          children: [
            // Ambient neon rings
            Positioned.fill(
              child: AnimatedBuilder(
                animation: _pulseAnimation,
                builder: (context, _) {
                  return CustomPaint(
                    painter: _NeonRingPainter(
                      scale: _isHovering ? 1.2 : _pulseAnimation.value,
                      color: _isHovering ? _hoverColor : AppTheme.primaryOrange,
                      centerX: cx,
                      centerY: cy,
                    ),
                  );
                },
              ),
            ),

            // Central drop target
            Positioned(
              left: cx - 80,
              top: cy - 80,
              child: DragTarget<SportType>(
                onWillAcceptWithDetails: (data) {
                  setState(() {
                    _isHovering = true;
                    _hoveredSport = data.data;
                  });
                  HapticFeedback.lightImpact();
                  return true;
                },
                onLeave: (data) {
                  setState(() {
                    _isHovering = false;
                    _hoveredSport = null;
                  });
                },
                onAcceptWithDetails: (sport) {
                  setState(() {
                    _isHovering = false;
                    _hoveredSport = null;
                  });
                  HapticFeedback.mediumImpact();
                  widget.onSportDropped(sport.data);
                },
                builder: (context, candidateData, rejectedData) {
                  return AnimatedBuilder(
                    animation: _pulseAnimation,
                    builder: (context, child) {
                      return Transform.scale(
                        scale: _isHovering ? 1.15 : _pulseAnimation.value,
                        child: child,
                      );
                    },
                    child: _DropTargetCircle(
                      isHovering: _isHovering,
                      neonColor: _hoverColor,
                    ),
                  );
                },
              ),
            ),

            // Sport buttons distributed around center
            for (int i = 0; i < _sports.length; i++)
              Positioned(
                left: positions[i].dx - 50,
                top: positions[i].dy - 50,
                child: _DraggableSportCircle(sport: _sports[i]),
              ),
          ],
        );
      },
    );
  }
}

class _NeonRingPainter extends CustomPainter {
  final double scale;
  final Color color;
  final double centerX;
  final double centerY;

  _NeonRingPainter({
    required this.scale,
    required this.color,
    required this.centerX,
    required this.centerY,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color.withAlpha(15)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    for (int i = 1; i <= 4; i++) {
      canvas.drawCircle(Offset(centerX, centerY), 80.0 * scale + i * 30, paint);
    }
  }

  @override
  bool shouldRepaint(_NeonRingPainter old) =>
      old.scale != scale || old.color != color;
}

class _DropTargetCircle extends StatelessWidget {
  final bool isHovering;
  final Color neonColor;

  const _DropTargetCircle({required this.isHovering, required this.neonColor});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      width: 160,
      height: 160,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isHovering ? neonColor.withAlpha(30) : const Color(0xFF111111),
        border: Border.all(
          color: isHovering ? neonColor : AppTheme.primaryOrange,
          width: isHovering ? 3 : 2,
        ),
        boxShadow: [
          BoxShadow(
            color: (isHovering ? neonColor : AppTheme.primaryOrange).withAlpha(
              isHovering ? 140 : 70,
            ),
            blurRadius: isHovering ? 40 : 20,
            spreadRadius: isHovering ? 6 : 2,
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 200),
            child: isHovering
                ? Icon(
                    Icons.check_circle_outline_rounded,
                    key: const ValueKey('check'),
                    color: neonColor,
                    size: 38,
                  )
                : Icon(
                    Icons.sports_outlined,
                    key: const ValueKey('sport'),
                    color: AppTheme.primaryOrange,
                    size: 38,
                  ),
          ),
          const SizedBox(height: 6),
          Text(
            isHovering ? 'Release!' : 'Drop Sport\nHere',
            textAlign: TextAlign.center,
            style: GoogleFonts.manrope(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: isHovering ? neonColor : AppTheme.primaryOrange,
              height: 1.3,
            ),
          ),
        ],
      ),
    );
  }
}

class _DraggableSportCircle extends StatefulWidget {
  final SportData sport;

  const _DraggableSportCircle({required this.sport});

  @override
  State<_DraggableSportCircle> createState() => _DraggableSportCircleState();
}

class _DraggableSportCircleState extends State<_DraggableSportCircle>
    with SingleTickerProviderStateMixin {
  bool _isDragging = false;

  @override
  Widget build(BuildContext context) {
    return Draggable<SportType>(
      data: widget.sport.type,
      onDragStarted: () {
        setState(() => _isDragging = true);
        HapticFeedback.selectionClick();
      },
      onDragEnd: (_) {
        setState(() => _isDragging = false);
      },
      feedback: Material(
        color: Colors.transparent,
        child: _SportCircleBody(sport: widget.sport, opacity: 0.9, scale: 1.15),
      ),
      childWhenDragging: Opacity(
        opacity: 0.2,
        child: _SportCircleBody(sport: widget.sport),
      ),
      child: _SportCircleBody(
        sport: widget.sport,
        scale: _isDragging ? 0.9 : 1.0,
      ),
    );
  }
}

class _SportCircleBody extends StatelessWidget {
  final SportData sport;
  final double opacity;
  final double scale;

  const _SportCircleBody({
    required this.sport,
    this.opacity = 1.0,
    this.scale = 1.0,
  });

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: opacity,
      child: Transform.scale(
        scale: scale,
        child: SizedBox(
          width: 100,
          height: 100,
          child: Transform.translate(
            offset: const Offset(0, -8),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: sport.neonColor.withAlpha(25),
                    border: Border.all(color: sport.neonColor, width: 2),
                    boxShadow: [
                      BoxShadow(
                        color: sport.neonColor.withAlpha(100),
                        blurRadius: 18,
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                  child: Center(
                    child: Text(
                      sport.emoji,
                      style: const TextStyle(fontSize: 28),
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  sport.name,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.manrope(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: sport.neonColor,
                    shadows: [
                      Shadow(
                        color: sport.neonColor.withAlpha(180),
                        blurRadius: 8,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

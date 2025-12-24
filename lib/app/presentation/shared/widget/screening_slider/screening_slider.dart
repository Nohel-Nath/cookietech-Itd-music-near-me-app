import 'dart:math';

import 'package:music_near_me/app/domain/model/option.dart';
import 'package:music_near_me/app/presentation/shared/widget/screening_slider/screening_state.dart';
import 'package:music_near_me/app/presentation/styles/colors.dart';
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';


/// Callback invoked whenever the user selects a different option.
typedef OnOptionSelected = void Function(
    Option option,
    int index,
    );



class ScoreSlider extends StatefulWidget {
  final List<Option> options;
  final double trackWidth;
  final double trackContainerWidth;
  final Color activeTrackColor;
  final Color thumbColor;
  final Color divisionColor;
  final Color inactiveTrackColor;
  final double emojiSize;
  final double? maxDivisionGap;
  final OnOptionSelected onOptionSelected;
  final Option? selectedOption;

  const ScoreSlider({
    required this.options,
    required this.onOptionSelected,
    this.trackWidth = 12,
    this.trackContainerWidth = 32,
    this.activeTrackColor = primaryColor,
    this.thumbColor = secondaryColor,
    this.divisionColor = lightGrey,
    this.inactiveTrackColor = const Color(0xFFDFD7CF),
    this.emojiSize = 40,
    this.maxDivisionGap,
    this.selectedOption,
    super.key,
  });

  @override
  State<ScoreSlider> createState() => _ScoreSliderState();
}

class _ScoreSliderState extends State<ScoreSlider> {
  late final List<Option> _options;
  late double _position;

  @override
  void initState() {
    super.initState();
    _options = [...widget.options]..sort((a, b) => a.score.compareTo(b.score));
    
    // Set initial position based on selectedOption
    if (widget.selectedOption != null) {
      final index = _options.indexWhere((option) => 
        option.score == widget.selectedOption!.score && 
        option.label == widget.selectedOption!.label
      );
      if (index != -1) {
        _position = index.toDouble();
      } else {
        _position = 0;
      }
    } else {
      _position = 0;
    }
  }

  @override
  void didUpdateWidget(ScoreSlider oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selectedOption != oldWidget.selectedOption) {
      final index = _options.indexWhere((option) => 
        option.score == widget.selectedOption!.score && 
        option.label == widget.selectedOption!.label
      );
      if (index != -1) {
        setState(() {
          _position = index.toDouble();
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      final height = constraints.maxHeight;
      final width = constraints.maxWidth;
      final count = _options.length;
      final rawGap = height / count;
      final cellGap = widget.maxDivisionGap != null
          ? min(rawGap, widget.maxDivisionGap!)
          : rawGap;
      final span = cellGap * (count - 1);
      final topY = (height - span) / 2;
      final bottomY = topY + span;

      // Calculate text width based on available space
      final textAreaWidth = (width - widget.trackContainerWidth) * 0.4;

      return Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Left text area
          SizedBox(
            width: textAreaWidth,
            child: Stack(
              children: List.generate(count, (i) {
                final idx = count - 1 - i;
                final option = _options[idx];
                final selected = idx == _position.round();
                final textColor = selected 
                    ? primaryTextColor
                    : context.color.surfaceDim;
                
                // Calculate exact position to match divisions
                final y = bottomY - idx * cellGap;
                
                return Positioned(
                  left: 8,
                  top: y - 20, // Adjust to center with division
                  child: GestureDetector(
                    onTap: () => _jumpTo(idx.toDouble()),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _formatScore(option.score),
                          style: context.textTheme.bodyLarge?.copyWith(
                            fontSize: 18,
                            color: textColor,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 8),
                        SizedBox(
                          width: textAreaWidth - 16,
                          child: Text(
                            option.label,
                            style: context.textTheme.labelLarge?.copyWith(
                              fontSize: dimen_12.sp,
                              fontWeight: FontWeight.w800,
                              color: textColor,
                              height: 1.1,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ),

          // Middle spacer
          Expanded(
            child: Align(
              alignment: Alignment.center,
              child: SizedBox(
                width: widget.trackContainerWidth,
                child: GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onVerticalDragUpdate: (d) {
                    final raw = (bottomY - d.localPosition.dy) / cellGap;
                    setState(() => _position = raw.clamp(0, count - 1));
                  },
                  onVerticalDragEnd: (_) => _jumpTo(_position.roundToDouble()),
                  onTapDown: (t) {
                    final raw = (bottomY - t.localPosition.dy) / cellGap;
                    _jumpTo(raw.roundToDouble());
                  },
                  child: CustomPaint(
                    size: Size(widget.trackContainerWidth, height),
                    painter: _TrackPainter(
                      count: count,
                      position: _position.round(),
                      trackWidth: widget.trackWidth,
                      activeColor: widget.activeTrackColor,
                      thumbColor: widget.thumbColor,
                      divisionColor: widget.divisionColor,
                      inactiveColor: widget.inactiveTrackColor,
                      topY: topY,
                      bottomY: bottomY,
                      cellGap: cellGap,
                    ),
                  ),
                ),
              ),
            ),
          ),

          // Emojis
          SizedBox(
            width: textAreaWidth,
            child: Stack(
              children: List.generate(count, (i) {
                final idx = count - 1 - i;
                final emoji = _getScreeningStateFromScore(_options[idx].score).iconPath;
                final selected = idx == _position.round();
                
                // Calculate exact position to match divisions
                final y = bottomY - idx * cellGap;
                
                return Positioned(
                  right: 16,
                  top: y - widget.emojiSize * 0.4, // Center emoji with division
                  child: SvgPicture.asset(
                    emoji,
                    width: widget.emojiSize * 0.8,
                  ),
                );
              }),
            ),
          ),
        ],
      );
    },);
  }

  ScreeningState _getScreeningStateFromScore(int score){
    switch(score){
      case 0 : return ScreeningState.none;
      case 1 : return ScreeningState.mild;
      case 2 : return ScreeningState.moderate;
      case 3 : return ScreeningState.severe;
      case 4 : return ScreeningState.verySevere;
    }
    return ScreeningState.none;
  }


  void _jumpTo(double pos) {
    setState(() => _position = pos.clamp(0, _options.length - 1));
    widget.onOptionSelected(_options[_position.round()], _position.round());
  }

  String _formatScore(int s) => s >= 0 ? '+$s' : '$s';
}

class _TrackPainter extends CustomPainter {
  final int count;
  final int position;
  final double trackWidth;
  final Color activeColor;
  final Color thumbColor;
  final Color divisionColor;
  final Color inactiveColor;
  final double topY;
  final double bottomY;
  final double cellGap;

  _TrackPainter({
    required this.count,
    required this.position,
    required this.trackWidth,
    required this.activeColor,
    required this.thumbColor,
    required this.divisionColor,
    required this.inactiveColor,
    required this.topY,
    required this.bottomY,
    required this.cellGap,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    
    // Inactive track
    final bgPaint = Paint()
      ..color = inactiveColor
      ..strokeWidth = trackWidth
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      Offset(cx, topY - cellGap / 2),
      Offset(cx, bottomY + cellGap / 2),
      bgPaint,
    );

    // Active track - draw from thumb position to bottom
    final positionY = bottomY - position * cellGap;
    final activePaint = Paint()
      ..color = activeColor
      ..strokeWidth = trackWidth
      ..strokeCap = StrokeCap.round;
      
    // Always draw active track from thumb to bottom
    canvas.drawLine(
      Offset(cx, positionY),
      Offset(cx, bottomY + cellGap / 2),
      activePaint,
    );

    // Divisions and thumb
    for (int i = 0; i < count; i++) {
      final y = bottomY - i * cellGap;
      final center = Offset(cx, y);
      
      if (i == position) {
        // Current division (thumb)
        // Outer light blue ring
        final outerRingPaint = Paint()
          ..color = semiTransparentBlue
          ..style = PaintingStyle.fill;
        canvas.drawCircle(center, trackWidth * 1.8, outerRingPaint);
        
        // Main blue circle
        final thumbPaint = Paint()
          ..color = thumbColor
          ..style = PaintingStyle.fill;
        canvas.drawCircle(center, trackWidth * 1.4, thumbPaint);
        
        // White arcs at top and bottom with gaps on left and right
        final arcPaint = Paint()
          ..color = Colors.white
          ..strokeWidth = trackWidth * 0.3
          ..style = PaintingStyle.stroke
          ..strokeCap = StrokeCap.round
          ..isAntiAlias = true;
        
        final radius = trackWidth * 0.7;
        final rect = Rect.fromCircle(center: center, radius: radius);
        
        // Top semicircle arc (with gaps on sides)
        canvas.drawArc(
          rect,
          -pi * 5/6,   // Start at top-left (-150 degrees)
          pi * 2/3,    // 120 degrees sweep
          false,
          arcPaint,
        );
        
        // Bottom semicircle arc (with gaps on sides)
        canvas.drawArc(
          rect,
          pi * 1/6,    // Start at bottom-right (30 degrees)
          pi * 2/3,    // 120 degrees sweep
          false,
          arcPaint,
        );
      } else if (i > position) {
        // Divisions only on inactive track (above the selected position)
        // Same design as thumb but with gray center
        
        // Outer light blue ring
        final outerRingPaint = Paint()
          ..color = semiTransparentBlue
          ..style = PaintingStyle.fill;
        canvas.drawCircle(center, trackWidth * 1.8, outerRingPaint);
        
        // Gray center circle instead of blue
        final divisionPaint = Paint()
          ..color = divisionColor
          ..style = PaintingStyle.fill;
        canvas.drawCircle(center, trackWidth * 1.4, divisionPaint);
        
        // White arcs at top and bottom with gaps on left and right
        final arcPaint = Paint()
          ..color = Colors.white
          ..strokeWidth = trackWidth * 0.3
          ..style = PaintingStyle.stroke
          ..strokeCap = StrokeCap.round
          ..isAntiAlias = true;
        
        final radius = trackWidth * 0.7;
        final rect = Rect.fromCircle(center: center, radius: radius);
        
        // Top semicircle arc (with gaps on sides)
        canvas.drawArc(
          rect,
          -pi * 5/6,   // Start at top-left (-150 degrees)
          pi * 2/3,    // 120 degrees sweep
          false,
          arcPaint,
        );
        
        // Bottom semicircle arc (with gaps on sides)
        canvas.drawArc(
          rect,
          pi * 1/6,    // Start at bottom-right (30 degrees)
          pi * 2/3,    // 120 degrees sweep
          false,
          arcPaint,
        );
      }
      // No divisions on active track (below the selected position)
    }
  }

  @override
  bool shouldRepaint(covariant _TrackPainter old) {
    return old.position != position ||
        old.activeColor != activeColor ||
        old.inactiveColor != inactiveColor;
  }
}
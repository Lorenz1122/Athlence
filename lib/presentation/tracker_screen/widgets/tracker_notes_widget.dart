import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_theme.dart';

class TrackerNotesWidget extends StatefulWidget {
  final String text;
  final Function(String) onChanged;

  const TrackerNotesWidget({
    super.key,
    required this.text,
    required this.onChanged,
  });

  @override
  State<TrackerNotesWidget> createState() => _TrackerNotesWidgetState();
}

class _TrackerNotesWidgetState extends State<TrackerNotesWidget> {
  late TextEditingController _controller;
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.text);
  }

  @override
  void didUpdateWidget(TrackerNotesWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Only update controller if text changed externally (not from user typing)
    if (oldWidget.text != widget.text && widget.text != _controller.text) {
      _controller.text = widget.text;
      _controller.selection = TextSelection.fromPosition(
        TextPosition(offset: _controller.text.length),
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: _focusNode.hasFocus
              ? AppTheme.primaryOrange.withAlpha(180)
              : AppTheme.cardBorder,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: AppTheme.primaryOrange.withAlpha(51),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.notes_rounded,
                  color: AppTheme.primaryOrange,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                'Notes',
                style: GoogleFonts.manrope(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.textPrimary,
                ),
              ),
              const Spacer(),
              Text(
                'synced to dashboard',
                style: GoogleFonts.manrope(
                  fontSize: 10,
                  color: AppTheme.primaryOrange.withAlpha(180),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Focus(
            onFocusChange: (_) => setState(() {}),
            child: TextField(
              controller: _controller,
              focusNode: _focusNode,
              maxLines: null,
              minLines: 3,
              style: GoogleFonts.manrope(
                fontSize: 14,
                color: AppTheme.textPrimary,
                height: 1.5,
              ),
              decoration: InputDecoration(
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                contentPadding: EdgeInsets.zero,
                fillColor: Colors.transparent,
                hintText: 'Write your notes here...',
                hintStyle: GoogleFonts.manrope(
                  fontSize: 14,
                  color: AppTheme.textMuted,
                ),
              ),
              onChanged: (val) {
                widget.onChanged(val);
              },
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:material_ui/material_ui.dart';

import 'package:homework10/data/models/note_model.dart';
import 'package:homework10/core/ui/app_colors.dart';
import 'package:homework10/core/ui/app_text_styles.dart';

class TodoCard extends StatefulWidget {
  final NoteModel note;
  final Color stripeColor;
  final VoidCallback onTap;
  final VoidCallback onLongPress;

  const TodoCard({
    super.key,
    required this.note,
    required this.stripeColor,
    required this.onTap,
    required this.onLongPress,
  });

  @override
  State<TodoCard> createState() => _TodoCardState();
}

class _TodoCardState extends State<TodoCard> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(20);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      decoration: BoxDecoration(
        color: _isPressed ? AppColors.accentLight : AppColors.surface,
        borderRadius: borderRadius,
        border: Border.all(
          color: _isPressed
              ? AppColors.accent.withValues(alpha: 0.35)
              : Colors.transparent,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.accent.withValues(alpha: 0.08),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: borderRadius,
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
          hoverColor: Colors.transparent,
          onHighlightChanged: (value) => setState(() => _isPressed = value),
          onTap: widget.onTap,
          onLongPress: widget.onLongPress,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    width: 4,
                    decoration: BoxDecoration(
                      color: widget.stripeColor,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.note.title,
                          style: AppTextStyles.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        if (widget.note.description.isNotEmpty) ...[
                          const SizedBox(height: 4),
                          Text(
                            widget.note.description,
                            style: AppTextStyles.body,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

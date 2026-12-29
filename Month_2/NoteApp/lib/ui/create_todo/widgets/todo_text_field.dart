import 'package:material_ui/material_ui.dart';

import 'package:homework10/core/ui/app_colors.dart';
import 'package:homework10/core/ui/app_text_styles.dart';

class TodoTextField extends StatefulWidget {
  final String label;
  final String hint;
  final TextEditingController controller;
  final ValueChanged<String>? onChanged;
  final int lines;
  final TextInputAction? textInputAction;

  const TodoTextField({
    super.key,
    required this.label,
    required this.hint,
    required this.controller,
    this.onChanged,
    this.lines = 1,
    this.textInputAction,
  });

  @override
  State<TodoTextField> createState() => _TodoTextFieldState();
}

class _TodoTextFieldState extends State<TodoTextField> {
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_onFocusChanged);
  }

  void _onFocusChanged() => setState(() {});

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  OutlineInputBorder _border(Color color, double width) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide(color: color, width: width),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          style: AppTextStyles.label.copyWith(
            color: _focusNode.hasFocus ? AppColors.accent : null,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: widget.controller,
          focusNode: _focusNode,
          onChanged: widget.onChanged,
          minLines: widget.lines,
          maxLines: widget.lines,
          textInputAction: widget.textInputAction,
          textCapitalization: TextCapitalization.sentences,
          cursorColor: AppColors.accent,
          style: AppTextStyles.input,
          decoration: InputDecoration(
            hintText: widget.hint,
            hintStyle: AppTextStyles.input.copyWith(color: AppColors.textHint),
            filled: true,
            fillColor: AppColors.surface,
            hoverColor: Colors.transparent,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
            enabledBorder: _border(AppColors.border, 1),
            focusedBorder: _border(AppColors.accent, 2),
          ),
        ),
      ],
    );
  }
}

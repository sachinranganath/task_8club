import 'package:flutter/material.dart';

class MultilineTextField extends StatelessWidget {
  final String hintText;
  final int characterLimit;
  final void Function(String)? onChanged;

  const MultilineTextField({
    super.key,
    required this.hintText,
    required this.characterLimit,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface, 
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextField(
        onChanged: onChanged,
        maxLines: null,
        minLines: 5,
        maxLength: characterLimit,
        style: theme.textTheme.bodyMedium?.copyWith(
          color: theme.colorScheme.onSurface, 
          fontSize: 16,
          fontWeight: FontWeight.w400,
        ),
        cursorColor: theme.colorScheme.primary, 
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: theme.textTheme.bodyMedium?.copyWith(
            color: theme.hintColor, 
            fontWeight: FontWeight.w400,
          ),
          border: InputBorder.none,
          counterText: '',
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
        ),
      ),
    );
  }
}

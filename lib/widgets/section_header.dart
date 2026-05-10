import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    this.action,
    this.onAction,
  });

  final String title;
  final String? action;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: AppTheme.darkText,
            ),
          ),
        ),
        if (action != null)
          onAction == null
              ? Text(
                  action!,
                  style: const TextStyle(
                    color: AppTheme.faintText,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                )
              : TextButton(onPressed: onAction, child: Text(action!)),
      ],
    );
  }
}

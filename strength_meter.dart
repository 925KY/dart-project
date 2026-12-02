import 'package:flutter/material.dart';

import '../engine/strength_level.dart';
import '../theme/app_colors.dart';

/// Four bars plus the level in words.
class StrengthMeter extends StatelessWidget {
  const StrengthMeter({super.key, required this.level});

  final StrengthLevel level;

  @override
  Widget build(BuildContext context) {
    final color = AppColors.forLevel(level);
    final label =
        level == StrengthLevel.none ? 'Waiting for a password' : level.label;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: List.generate(4, (i) {
            final filled = i < level.bars;
            return Expanded(
              child: Padding(
                padding: EdgeInsets.only(right: i == 3 ? 0 : 8),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  height: 10,
                  decoration: BoxDecoration(
                    color: filled ? color : AppColors.barOff,
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
              ),
            );
          }),
        ),
        const SizedBox(height: 10),
        Text(
          label,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: level == StrengthLevel.none ? AppColors.textMuted : color,
          ),
        ),
      ],
    );
  }
}

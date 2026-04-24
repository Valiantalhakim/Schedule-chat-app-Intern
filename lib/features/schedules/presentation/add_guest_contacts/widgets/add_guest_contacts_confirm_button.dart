import 'package:flutter/material.dart';

import '../../add_guest_colors.dart';
import '../../add_guest_metrics.dart';

class AddGuestContactsConfirmButton extends StatelessWidget {
  const AddGuestContactsConfirmButton({
    super.key,
    required this.label,
    required this.onTap,
  });

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AddGuestMetrics.inputRadius),
      child: Ink(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(
          vertical: AddGuestMetrics.inputPaddingVertical,
        ),
        decoration: BoxDecoration(
          color: AddGuestColors.accent,
          borderRadius: BorderRadius.circular(AddGuestMetrics.inputRadius),
          boxShadow: const [
            BoxShadow(
              color: Color(0x331D71E8),
              blurRadius: 12,
              offset: Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              label,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
            const SizedBox(width: AddGuestMetrics.textGap),
            const Icon(
              Icons.check_circle_rounded,
              color: Colors.white,
              size: 18,
            ),
          ],
        ),
      ),
    );
  }
}

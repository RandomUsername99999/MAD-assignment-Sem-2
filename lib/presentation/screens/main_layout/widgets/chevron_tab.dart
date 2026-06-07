import 'package:flutter/material.dart';
import 'package:useful_app/presentation/shared/clippers/chevron.dart';
import 'package:useful_app/presentation/themes/gradient_theme_extension.dart';

class ChevronTab extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;
  final bool isFirst;
  final bool isLast;

  const ChevronTab({
    super.key,
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onTap,
    this.isFirst = false,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    final Color contentColor = isSelected
        ? Theme.of(context).colorScheme.secondary
        : Theme.of(context).colorScheme.secondary;

    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        height: 65,
        child: Stack(
          children: [
            ClipPath(
              clipper: ChevronClipper(isFirst: isFirst, isLast: isLast),
              child: Container(color: Colors.black),
            ),
            Padding(
              padding: const EdgeInsets.all(2.0),
              child: ClipPath(
                clipper: ChevronClipper(isFirst: isFirst, isLast: isLast),
                child: Container(
                  decoration: BoxDecoration(
                    gradient: isSelected
                        ? Theme.of(
                            context,
                          ).extension<AppGradientTheme>()!.cardGradient
                        : LinearGradient(
                            colors: [
                              Theme.of(context).colorScheme.primary,
                              Theme.of(context).colorScheme.primary,
                            ],
                          ),
                  ),
                  alignment: Alignment.center,
                  padding: EdgeInsets.only(
                    left: (isFirst || isLast) ? 12 : 20,
                    right: isLast ? 12 : 4,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(icon, size: 18, color: contentColor),
                      const SizedBox(height: 2),
                      Text(
                        label,
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 9,
                          color: contentColor,
                          height: 1.1,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

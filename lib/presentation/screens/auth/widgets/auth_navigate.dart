import 'package:flutter/material.dart';
import 'package:useful_app/presentation/shared/clippers/semicircle.dart';
import 'package:useful_app/presentation/themes/gradient_theme_extension.dart';

class AuthNavigate extends StatelessWidget {
  final VoidCallback onClick;
  final String text;
  const AuthNavigate({super.key, required this.onClick, required this.text});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final gradientTheme = theme.extension<AppGradientTheme>()!;

    return Center(
      // Outer Semi Circle
      child: SizedBox(
        width: 350,
        height: 250,
        child: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            // 1. OUTER SEMICIRCLE
            ClipPath(
              clipper: const Semicircle(),
              child: Container(
                width: 350,
                height: 250,
                color: theme.colorScheme.primary,
              ),
            ),

            //Outline
            ClipPath(
              clipper: const Semicircle(),
              child: Container(
                width: 260,
                height: 245,
                color: theme.colorScheme.secondary,
              ),
            ),

            // Inner Semicircle
            Padding(
              padding: const EdgeInsets.only(bottom: 2.5),
              child: ClipPath(
                clipper: const Semicircle(),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: onClick,
                    child: Container(
                      width: 250,
                      height: 220,
                      decoration: BoxDecoration(
                        gradient: gradientTheme.cardGradient,
                      ),
                      child: Container(
                        width: 150,
                        alignment: Alignment.bottomCenter,
                        child: Padding(
                          padding: EdgeInsets.only(
                            bottom: 16.0,
                            left: 12,
                            right: 12,
                          ),
                          child: Text(
                            text,
                            softWrap: true,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1.5,
                              fontSize: 20,
                            ),
                          ),
                        ),
                      ),
                    ),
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

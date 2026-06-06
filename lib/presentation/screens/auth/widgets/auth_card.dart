import 'package:flutter/material.dart';
import 'package:useful_app/presentation/themes/gradient_theme_extension.dart';

List<Widget> AuthCard() {
  return const [
    _OuterLoginCard(height: 550, width: 350),
    _InnerLoginCard(height: 450, width: 290),
  ];
}

class _OuterLoginCard extends StatelessWidget {
  final double height;
  final double width;
  const _OuterLoginCard({super.key, required this.height, required this.width});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height, //550
      width: width, //350

      child: Card(
        color: Theme.of(context).colorScheme.primary,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(10),
            bottomRight: Radius.circular(10),
          ),
        ),
      ),
    );
  }
}

class _InnerLoginCard extends StatelessWidget {
  final double height;
  final double width;
  const _InnerLoginCard({super.key, required this.height, required this.width});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final gradientTheme = theme.extension<AppGradientTheme>()!;
    return Card(
      shape: RoundedRectangleBorder(
        side: BorderSide(color: theme.colorScheme.secondary, width: 2.0),
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          gradient: gradientTheme.cardGradient,
        ),
        child: SizedBox(height: height, width: width),
      ),
    );
  }
}

import 'package:flutter/material.dart';

//I'm making this since the normal ThemeData isn't going to work out with the styles I want
class AppGradientTheme extends ThemeExtension<AppGradientTheme> {
  final LinearGradient bgGradient;
  final LinearGradient
  cardGradient; //Used for forms, logins and registering users
  final Color cardOutlineColor;

  const AppGradientTheme({
    required this.bgGradient,
    required this.cardGradient,
    required this.cardOutlineColor,
  });

  @override
  AppGradientTheme copyWith({
    LinearGradient? bgGradient,
    LinearGradient? cardGradient,
    Color? cardOutlineColor,
  }) {
    return AppGradientTheme(
      bgGradient: bgGradient ?? this.bgGradient,
      cardGradient: cardGradient ?? this.cardGradient,
      cardOutlineColor: cardOutlineColor ?? this.cardOutlineColor,
    );
  }

  @override //Woah it seems like this can overide the smooth transition that theme data uses
  AppGradientTheme lerp(ThemeExtension<AppGradientTheme>? other, double t) {
    if (other is! AppGradientTheme) return this;
    return AppGradientTheme(
      bgGradient: LinearGradient.lerp(bgGradient, other.bgGradient, t)!,
      cardGradient: LinearGradient.lerp(cardGradient, other.cardGradient, t)!,
      cardOutlineColor: Color.lerp(
        cardOutlineColor,
        other.cardOutlineColor,
        t,
      )!,
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:useful_app/presentation/shared/clippers/hexagon.dart';

class AuthConfirm extends ConsumerStatefulWidget {
  final VoidCallback onTap;
  final bool isLoading;
  final String text;
  const AuthConfirm({
    super.key,
    required this.onTap,
    required this.isLoading,
    required this.text,
  });

  @override
  ConsumerState<AuthConfirm> createState() => _LoginButtonState();
}

class _LoginButtonState extends ConsumerState<AuthConfirm> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ClipPath(
      clipper: Hexagon(),
      child: Container(
        color: theme.colorScheme.secondary,
        width: 125,
        height: 125,
        alignment: Alignment.center,
        child: ClipPath(
          clipper: Hexagon(), // Use your custom clipper
          child: Container(
            color: theme.colorScheme.primary,
            width: 120,
            height: 120,
            child: Center(
              child: ClipPath(
                clipper: Hexagon(),
                child: Container(
                  height: 105,
                  width: 105,
                  color: theme.colorScheme.secondary,
                  child: Center(
                    child: ClipPath(
                      clipper: Hexagon(),
                      child: InkWell(
                        onTap: widget.isLoading ? null : widget.onTap,
                        child: Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.green,
                                const Color.fromARGB(255, 1, 72, 5),
                              ],
                            ),
                          ),
                          child: Center(
                            child: widget.isLoading
                                ? const CircularProgressIndicator()
                                : Text(
                                    widget.text,
                                    style: TextStyle(fontSize: 20),
                                  ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ), // The original rectangular widget
          ),
        ),
      ),
    );
  }
}

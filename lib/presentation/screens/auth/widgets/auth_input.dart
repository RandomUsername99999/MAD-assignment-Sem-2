import 'package:flutter/material.dart';
import 'package:useful_app/presentation/shared/clippers/input_label.dart';

class AuthInput extends StatefulWidget {
  final String text;
  final IconData icon;
  final bool isPassword;
  final TextEditingController? controller;

  const AuthInput({
    super.key,
    required this.text,
    required this.icon,
    this.isPassword = false,
    this.controller,
  });

  @override
  State<AuthInput> createState() => _AuthInputState();
}

class _AuthInputState extends State<AuthInput> {
  late bool _obscureText;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.isPassword;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            ClipPath(
              clipper: InputLabel(),
              child: Container(
                color: theme.colorScheme.primary,
                width: 200,
                height: 20,
                child: Padding(
                  padding: const EdgeInsets.only(left: 8.0),
                  child: Text(
                    widget.text,
                    style: const TextStyle(fontSize: 15),
                  ),
                ),
              ),
            ),
            Container(
              color: theme.colorScheme.primary,
              child: Icon(
                widget.icon,
                size: 25,
                color: theme.colorScheme.secondary,
              ),
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(14, 0, 14, 8),
          child: TextField(
            controller: widget.controller,
            cursorColor: theme.colorScheme.primary,
            obscureText: _obscureText,
            obscuringCharacter: "#",
            decoration: InputDecoration(
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: theme.colorScheme.secondary,
                  width: 1.5,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: theme.colorScheme.secondary,
                  width: 2.0,
                ),
              ),
              hintText: widget.text,
              suffixIcon: widget.isPassword
                  ? IconButton(
                      icon: Icon(
                        _obscureText ? Icons.visibility_off : Icons.visibility,
                        color: theme.colorScheme.secondary,
                      ),
                      onPressed: () {
                        setState(() {
                          _obscureText = !_obscureText;
                        });
                      },
                    )
                  : null,
            ),
          ),
        ),
        SizedBox(height: 20),
      ],
    );
  }
}

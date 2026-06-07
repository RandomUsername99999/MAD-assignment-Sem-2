import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:haptic_kit/haptic_kit.dart';
import 'package:useful_app/presentation/screens/auth/widgets/auth_card.dart';
import 'package:useful_app/presentation/screens/auth/widgets/auth_confirm.dart';
import 'package:useful_app/presentation/screens/auth/widgets/auth_input.dart';
import 'package:useful_app/presentation/screens/auth/widgets/auth_navigate.dart';
import 'package:useful_app/presentation/screens/auth/widgets/auth_title.dart';
import 'package:useful_app/presentation/themes/gradient_theme_extension.dart';
import 'package:useful_app/providers/controllers/auth_controller.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Container(
        decoration: BoxDecoration(
          gradient: Theme.of(context).extension<AppGradientTheme>()!.bgGradient,
        ),
        child: Center(
          child: Column(
            children: [
              AuthNavigate(
                onClick: () {
                  Navigator.of(context).pushNamed('/login');
                },
                text: "Go To Login Page",
              ),
              Stack(
                alignment: Alignment.center,
                children: [
                  ...AuthCard(),
                  AuthTitle(title: "Registration Page"),
                  const _Inputs(),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Inputs extends ConsumerStatefulWidget {
  const _Inputs({super.key});

  @override
  ConsumerState<_Inputs> createState() => _ButtonsState();
}

class _ButtonsState extends ConsumerState<_Inputs> {
  final _usernameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  void _triggerFailureFeedback(BuildContext context, String message) async {
    try {
      await Haptics.notification(HapticNotificationStyle.error);
    } catch (e) {
      debugPrint("⚠️ Haptic Kit Error: $e");
    }

    if (context.mounted) {
      ScaffoldMessenger.of(context).hideCurrentSnackBar();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message, style: const TextStyle(color: Colors.white)),
          backgroundColor: Colors.redAccent,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authControllerProvider);
    final isProcessing = authState.isLoading;

    return SizedBox(
      width: 290,
      height: 550,
      child: Column(
        children: [
          const SizedBox(height: 120),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  AuthInput(
                    text: "username",
                    icon: Icons.account_box_outlined,
                    controller: _usernameController,
                    // Note: If you renamed the controller argument inside the AuthInput widget
                    // from 'name' to 'username', make sure to update its property name here too.
                  ),
                  const SizedBox(height: 16),

                  AuthInput(
                    text: "email",
                    icon: Icons.email,
                    controller: _emailController,
                  ),
                  const SizedBox(height: 16),

                  AuthInput(
                    text: "password",
                    icon: Icons.lock,
                    isPassword: true,
                    controller: _passwordController,
                  ),
                  const SizedBox(height: 16),

                  AuthInput(
                    text: "password_confirmation",
                    icon: Icons.lock,
                    isPassword: true,
                    controller: _confirmPasswordController,
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),

          AuthConfirm(
            text: "Register",
            isLoading: isProcessing,
            onTap: isProcessing
                ? () {}
                : () async {
                    debugPrint("Register button clicked!");

                    final username = _usernameController.text.trim();
                    final email = _emailController.text.trim();
                    final password = _passwordController.text.trim();
                    final confirmPassword = _confirmPasswordController.text
                        .trim();

                    if (username.isEmpty ||
                        email.isEmpty ||
                        password.isEmpty ||
                        confirmPassword.isEmpty) {
                      _triggerFailureFeedback(
                        context,
                        "Please fill in all registration fields.",
                      );
                      return;
                    }

                    if (password != confirmPassword) {
                      _triggerFailureFeedback(
                        context,
                        "Passwords do not match.",
                      );
                      return;
                    }

                    try {
                      await ref
                          .read(authControllerProvider.notifier)
                          .register(username, email, password, confirmPassword);

                      if (context.mounted) {
                        Navigator.of(context).pushReplacementNamed('/home');
                      }
                    } catch (err) {
                      if (context.mounted) {
                        final cleanMessage = err.toString().replaceAll(
                          "Exception: ",
                          "",
                        );

                        _triggerFailureFeedback(context, cleanMessage);
                      }
                    }
                  },
          ),
        ],
      ),
    );
  }
}

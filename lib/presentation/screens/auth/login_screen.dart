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
import 'package:useful_app/main.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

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
                  Navigator.of(context).pushReplacementNamed('/register');
                },
                text: "Go To Registration Page",
              ),
              Stack(
                alignment: Alignment.center,
                children: [
                  ...AuthCard(),
                  AuthTitle(title: "Login Page"),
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
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLocalLoading = false;

  // 💡 Updated to use the global key safely
  void _triggerFailureFeedback(String message) async {
    try {
      await Haptics.notification(HapticNotificationStyle.error);
    } catch (e) {
      debugPrint("Haptic Kit Error: $e");
    }

    scaffoldMessengerKey.currentState?.hideCurrentSnackBar();
    scaffoldMessengerKey.currentState?.showSnackBar(
      SnackBar(
        content: Text(message, style: const TextStyle(color: Colors.white)),
        backgroundColor: Colors.redAccent,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isProcessing = _isLocalLoading;

    return SizedBox(
      width: 290,
      height: 550,
      child: Column(
        children: [
          const SizedBox(height: 160),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                AuthInput(
                  text: "Username",
                  icon: Icons.account_box_outlined,
                  controller: _emailController,
                ),
                AuthInput(
                  text: "Password",
                  icon: Icons.lock,
                  isPassword: true,
                  controller: _passwordController,
                ),
              ],
            ),
          ),
          const SizedBox(height: 50),
          AuthConfirm(
            text: "Login",
            isLoading: isProcessing,
            onTap: isProcessing
                ? () {}
                : () async {
                    debugPrint("Login button clicked!");
                    final email = _emailController.text.trim();
                    final password = _passwordController.text.trim();

                    if (email.isEmpty || password.isEmpty) {
                      _triggerFailureFeedback(
                        "Please enter both username and password.",
                      );
                      return;
                    }

                    setState(() {
                      _isLocalLoading = true;
                    });

                    try {
                      await ref
                          .read(authControllerProvider.notifier)
                          .login(email, password);
                    } catch (err) {
                      if (mounted) {
                        setState(() {
                          _isLocalLoading = false;
                        });
                      }

                      String cleanMessage = err.toString();
                      if (cleanMessage.contains('Exception:')) {
                        cleanMessage = cleanMessage
                            .split('Exception:')
                            .last
                            .trim();
                      }

                      _triggerFailureFeedback(cleanMessage);
                    }
                  },
          ),
        ],
      ),
    );
  }
}

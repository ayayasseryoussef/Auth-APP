import 'package:auth_app/features/auth/view_model/auth_view_model.dart';
import 'package:auth_app/shared/widgets/custom_app_bar.dart';
import 'package:auth_app/shared/widgets/custom_text_field.dart';
import 'package:auth_app/shared/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LoginView extends ConsumerStatefulWidget {
  const LoginView({super.key});

  @override
  ConsumerState<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends ConsumerState<LoginView> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  String? emailError;
  String? passwordError;

  void _validateAndLogin() {
    setState(() {
      emailError = null;
      passwordError = null;
    });

    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    if (email.isEmpty) {
      setState(() => emailError = 'Email is required');
      return;
    }

    if (!email.contains('@')) {
      setState(() => emailError = 'Invalid email format');
      return;
    }

    if (password.isEmpty) {
      setState(() => passwordError = 'Password is required');
      return;
    }

    if (password.length < 6) {
      setState(() => passwordError = 'Password must be at least 6 characters');
      return;
    }

    ref.read(authViewModelProvider.notifier).login(email, password);
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authViewModelProvider);

    ref.listen(authViewModelProvider, (previous, next) {
      if (next.hasError) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(next.error.toString())),
        );
      }
    });

    return Scaffold(
      appBar: customAppBar('Login'),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            CustomTextField(
              controller: emailController,
              label: 'Email',
              errorText: emailError,
            ),
            const SizedBox(height: 16),
            CustomTextField(
              controller: passwordController,
              label: 'Password',
              obscureText: true,
              errorText: passwordError,
            ),
            const SizedBox(height: 24),
            PrimaryButton(
              title: 'Login',
              isLoading: authState.isLoading,
              onPressed: _validateAndLogin,
            ),
          ],
        ),
      ),
    );
  }
}
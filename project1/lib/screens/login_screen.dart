import 'package:flutter/material.dart';

import '../theme.dart';
import '../widgets/common.dart';
import 'main_shell.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController(text: 'ahmed@darzi.pk');
  final _password = TextEditingController(text: 'password');

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _signIn() {
    // UI only: no Firebase call in Week 12. Only checks for empty input.
    if (!_formKey.currentState!.validate()) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const MainShell()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Welcome back', style: heading(28)),
                  const SizedBox(height: 4),
                  Text('Sign in to manage your shop',
                      style: body(14, color: AppColors.muted)),
                  const SizedBox(height: 28),
                  LabeledField(
                    label: 'Email',
                    controller: _email,
                    keyboardType: TextInputType.emailAddress,
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Enter your email' : null,
                  ),
                  const SizedBox(height: 12),
                  LabeledField(
                    label: 'Password',
                    controller: _password,
                    obscure: true,
                    validator: (v) =>
                        (v == null || v.isEmpty) ? 'Enter your password' : null,
                  ),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () => showSoon(context, 'Forgot password'),
                      child: Text('Forgot password?',
                          style: body(12, color: AppColors.rose)),
                    ),
                  ),
                  const SizedBox(height: 8),
                  PrimaryButton(label: 'Sign in', onPressed: _signIn),
                  const SizedBox(height: 16),
                  Center(
                    child: Wrap(
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text('New here? ',
                            style: body(13, color: AppColors.muted)),
                        InkWell(
                          onTap: () => showSoon(context, 'Create account'),
                          child: Text('Create account',
                              style: body(13,
                                  weight: FontWeight.w700, color: AppColors.rose)),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

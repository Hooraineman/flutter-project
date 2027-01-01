import 'package:flutter/material.dart';
import 'package:stitchflow/core/router/routes.dart';
import 'package:stitchflow/core/theme/app_theme.dart';
import 'package:stitchflow/core/utils/format.dart';
import 'package:stitchflow/core/widgets/common_widgets.dart';
import 'package:stitchflow/features/auth/presentation/widgets/auth_button.dart';
import 'package:stitchflow/injection.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final email = TextEditingController(), pass = TextEditingController();

  @override
  void dispose() {
    email.dispose();
    pass.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
  final err = await DI.auth.signIn(email.text.trim(), pass.text);

  if (!mounted) return;

  if (err != null) {
    toast(context, err);
    return;
  }

  try {
    await DI.loadAll();

    if (!mounted) return;
    Navigator.pushReplacementNamed(context, Routes.home);
  } catch (e) {
    if (!mounted) return;
    toast(context, 'Data loading failed. Please try again.');
  }
}

  @override
  Widget build(BuildContext context) => Pg(center: true, children: [
        Text('Welcome back', style: serif(26)),
        gap(4),
        Text('Sign in to manage your shop', style: sans(12, c: C.mt)),
        gap(24),
        Field('Email', ctrl: email, type: TextInputType.emailAddress),
        gap(12),
        Field('Password', ctrl: pass, obscure: true),
        gap(10),
        Align(
          alignment: Alignment.centerRight,
          child: GestureDetector(
            onTap: () => Navigator.pushNamed(context, Routes.forgot),
            child: Text('Forgot password?', style: sans(12, c: C.sd)),
          ),
        ),
        gap(18),
        AuthButton('Sign in', _submit),
        gap(16),
        Link('New here?', 'Create account', () => Navigator.pushNamed(context, Routes.signup)),
      ]);
}

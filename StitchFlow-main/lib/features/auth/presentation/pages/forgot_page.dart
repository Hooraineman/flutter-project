import 'package:flutter/material.dart';
import 'package:stitchflow/core/router/routes.dart';
import 'package:stitchflow/core/theme/app_theme.dart';
import 'package:stitchflow/core/utils/format.dart';
import 'package:stitchflow/core/widgets/common_widgets.dart';
import 'package:stitchflow/features/auth/presentation/widgets/auth_button.dart';
import 'package:stitchflow/injection.dart';

class ForgotPage extends StatefulWidget {
  const ForgotPage({super.key});
  @override
  State<ForgotPage> createState() => _ForgotPageState();
}

class _ForgotPageState extends State<ForgotPage> {
  final email = TextEditingController();

  @override
  void dispose() {
    email.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final err = await DI.auth.sendResetLink(email.text.trim());
    if (!mounted) return;
    err == null ? Navigator.pushNamed(context, Routes.reset) : toast(context, err);
  }

  @override
  Widget build(BuildContext context) => Pg(title: 'Forgot password', center: true, children: [
        const IconBadge(Icons.mail_outline),
        gap(16),
        Text('Reset your password', style: serif(24)),
        gap(6),
        Text('Enter your email and we’ll send you a link to set a new password.', style: sans(12, c: C.mt)),
        gap(22),
        Field('Email', ctrl: email, type: TextInputType.emailAddress),
        gap(16),
        AuthButton('Send reset link', _submit),
        gap(16),
        Link('Remembered it?', 'Back to sign in', () => Navigator.pop(context)),
      ]);
}

import 'package:flutter/material.dart';
import 'package:stitchflow/core/router/routes.dart';
import 'package:stitchflow/core/theme/app_theme.dart';
import 'package:stitchflow/core/utils/format.dart';
import 'package:stitchflow/core/widgets/common_widgets.dart';
import 'package:stitchflow/features/auth/presentation/widgets/auth_button.dart';
import 'package:stitchflow/injection.dart';

class ResetPasswordPage extends StatefulWidget {
  const ResetPasswordPage({super.key});
  @override
  State<ResetPasswordPage> createState() => _ResetPasswordPageState();
}

class _ResetPasswordPageState extends State<ResetPasswordPage> {
  final a = TextEditingController(), b = TextEditingController();

  @override
  void dispose() {
    a.dispose();
    b.dispose();
    super.dispose();
  }

  Widget rule(String t, bool ok) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 3),
        child: Row(children: [
          Expanded(child: Text(t, style: sans(12, c: C.mt))),
          Icon(Icons.check, size: 16, color: ok ? C.ok : C.mt.withValues(alpha: .35)),
        ]),
      );

  Future<void> _submit() async {
    final err = await DI.auth.resetPassword(a.text, b.text);
    if (!mounted) return;
    if (err != null) return toast(context, err);
    toast(context, 'Password updated');
    Navigator.pushNamedAndRemoveUntil(context, Routes.login, (_) => false);
  }

  @override
  Widget build(BuildContext context) {
    final long = a.text.length >= 8, match = a.text.isNotEmpty && a.text == b.text;
    return Pg(title: 'Reset password', center: true, children: [
      const IconBadge(Icons.lock_outline),
      gap(16),
      Text('Set a new password', style: serif(24)),
      gap(6),
      Text('Choose a strong password you haven’t used before.', style: sans(12, c: C.mt)),
      gap(22),
      Field('New password', obscure: true, ctrl: a, onChanged: (_) => setState(() {})),
      gap(12),
      Field('Confirm new password', obscure: true, ctrl: b, onChanged: (_) => setState(() {})),
      gap(12),
      Box(Column(children: [rule('At least 8 characters', long), rule('Passwords match', match)]),
          pad: const EdgeInsets.symmetric(horizontal: 14, vertical: 8)),
      gap(16),
      AuthButton('Update password', _submit),
    ]);
  }
}

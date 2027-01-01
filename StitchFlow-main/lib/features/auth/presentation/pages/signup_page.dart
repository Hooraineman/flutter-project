import 'package:flutter/material.dart';
import 'package:stitchflow/core/router/routes.dart';
import 'package:stitchflow/core/theme/app_theme.dart';
import 'package:stitchflow/core/utils/format.dart';
import 'package:stitchflow/core/widgets/common_widgets.dart';
import 'package:stitchflow/features/auth/presentation/widgets/auth_button.dart';
import 'package:stitchflow/injection.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});
  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final c = {for (final k in ['name', 'shop', 'phone', 'email', 'pass', 'confirm']) k: TextEditingController()};

  @override
  void dispose() {
    for (final x in c.values) {
      x.dispose();
    }
    super.dispose();
  }

  Future<void> _submit() async {
  String t(String k) => c[k]!.text.trim();

  final err = await DI.auth.signUp((
    name: t('name'),
    shop: t('shop'),
    phone: t('phone'),
    email: t('email'),
    password: c['pass']!.text,
    confirm: c['confirm']!.text,
  ));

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
    toast(context, 'Account created, but data loading failed.');
  }
}

  @override
  Widget build(BuildContext context) => Pg(title: 'Create account', children: [
        Text('Set up your shop', style: serif(24)),
        gap(4),
        Text('Start managing customers and orders', style: sans(12, c: C.mt)),
        gap(20),
        Field('Full name', ctrl: c['name']),
        gap(12),
        Field('Shop name', ctrl: c['shop']),
        gap(12),
        Field('Phone number', ctrl: c['phone'], type: TextInputType.phone),
        gap(12),
        Field('Email', ctrl: c['email'], type: TextInputType.emailAddress),
        gap(12),
        Field('Password', ctrl: c['pass'], obscure: true),
        gap(12),
        Field('Confirm password', ctrl: c['confirm'], obscure: true),
        gap(22),
        AuthButton('Create account', _submit),
        gap(16),
        Link('Already have an account?', 'Sign in', () => Navigator.pop(context)),
      ]);
}

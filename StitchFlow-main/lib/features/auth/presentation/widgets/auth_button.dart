import 'package:flutter/material.dart';
import 'package:stitchflow/core/widgets/common_widgets.dart';
import 'package:stitchflow/injection.dart';

class AuthButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  const AuthButton(this.label, this.onTap, {super.key});
  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: DI.auth,
        builder: (_, __) => Btn(DI.auth.loading ? 'Please wait…' : label, DI.auth.loading ? null : onTap),
      );
}

import 'package:flutter/material.dart';
import 'package:stitchflow/core/router/routes.dart';
import 'package:stitchflow/core/theme/app_theme.dart';
import 'package:stitchflow/core/widgets/common_widgets.dart';

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});
  @override
  Widget build(BuildContext context) => Tab_([
        Text('Profile', style: serif(20)),
        gap(16),
        Box(Row(children: [
          const Avatar('AT', size: 48),
          const SizedBox(width: 12),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Ahmed Tailors', style: serif(16)),
            Text('Saddar Road, Peshawar', style: sans(12, c: C.mt)),
          ]),
        ])),
        gap(20),
        Btn('Sign out', () => Navigator.pushNamedAndRemoveUntil(context, Routes.login, (_) => false)),
      ]);
}

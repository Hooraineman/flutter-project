import 'package:flutter/material.dart';
import 'package:stitchflow/core/theme/app_theme.dart';

// ---------- Shared widgets ----------
class Box extends StatelessWidget {
  final Widget child;
  final EdgeInsets pad;
  final double r;
  const Box(this.child, {super.key, this.pad = const EdgeInsets.all(14), this.r = 18});
  @override
  Widget build(BuildContext context) => Container(
        padding: pad,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(r),
          boxShadow: [BoxShadow(color: C.sd.withValues(alpha: .1), blurRadius: 18, offset: const Offset(0, 6))],
        ),
        child: child,
      );
}

class Field extends StatelessWidget {
  final String label;
  final bool obscure;
  final TextEditingController? ctrl;
  final ValueChanged<String>? onChanged;
  final TextInputType? type;
  const Field(this.label, {super.key, this.obscure = false, this.ctrl, this.onChanged, this.type});
  @override
  Widget build(BuildContext context) => TextField(
        controller: ctrl,
        obscureText: obscure,
        onChanged: onChanged,
        keyboardType: type,
        style: sans(13),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: sans(13, c: C.mt),
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
        ),
      );
}

class Btn extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  const Btn(this.label, this.onTap, {super.key});
  @override
  Widget build(BuildContext context) => SizedBox(
        width: double.infinity,
        height: 50,
        child: FilledButton(
          style: FilledButton.styleFrom(
              backgroundColor: C.sd, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
          onPressed: onTap,
          child: Text(label, style: sans(14, c: Colors.white, w: FontWeight.w500)),
        ),
      );
}

class Pill extends StatelessWidget {
  final String status;
  const Pill(this.status, {super.key});
  @override
  Widget build(BuildContext context) {
    const m = {
      'Cutting': [Color(0xFFF3E3C3), Color(0xFF7A4E10)],
      'Stitching': [Color(0xFFDCE7F1), Color(0xFF2F5476)],
      'Ready': [Color(0xFFD5E6D3), Color(0xFF2F5B3A)],
      'Delivered': [Color(0xFFD5E6D3), Color(0xFF2F5B3A)],
      'Overdue': [Color(0xFFF9D9D5), Color(0xFFB42318)],
    };
    final c = m[status]!;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
      decoration: BoxDecoration(color: c[0], borderRadius: BorderRadius.circular(20)),
      child: Text(status, style: sans(11, c: c[1], w: FontWeight.w500)),
    );
  }
}

class Avatar extends StatelessWidget {
  final String text;
  final double size;
  const Avatar(this.text, {super.key, this.size = 38});
  @override
  Widget build(BuildContext context) => CircleAvatar(
        radius: size / 2,
        backgroundColor: C.sl,
        child: Text(text, style: sans(size * .34, c: C.sd, w: FontWeight.w700)),
      );
}

class IconBadge extends StatelessWidget {
  final IconData icon;
  const IconBadge(this.icon, {super.key});
  @override
  Widget build(BuildContext context) => Container(
        width: 64,
        height: 64,
        decoration: BoxDecoration(color: C.sl, borderRadius: BorderRadius.circular(22)),
        child: Icon(icon, color: C.sd, size: 30),
      );
}

/// Scrollable page with optional app bar, used by all auth/detail screens.
class Pg extends StatelessWidget {
  final String? title;
  final List<Widget> children;
  final bool center;
  const Pg({super.key, this.title, required this.children, this.center = false});
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: title == null ? null : AppBar(title: Text(title!)),
        body: SafeArea(
          child: LayoutBuilder(
            builder: (_, box) => SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: box.maxHeight - 28),
                child: Column(
                  mainAxisAlignment: center ? MainAxisAlignment.center : MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: children,
                ),
              ),
            ),
          ),
        ),
      );
}

class Link extends StatelessWidget {
  final String lead, action;
  final VoidCallback onTap;
  const Link(this.lead, this.action, this.onTap, {super.key});
  @override
  Widget build(BuildContext context) => Center(
        child: GestureDetector(
          onTap: onTap,
          child: Text.rich(TextSpan(text: '$lead ', style: sans(12, c: C.mt), children: [
            TextSpan(text: action, style: sans(12, c: C.sd, w: FontWeight.w700)),
          ])),
        ),
      );
}


class Tab_ extends StatelessWidget {
  final List<Widget> children;
  const Tab_(this.children, {super.key});
  @override
Widget build(BuildContext context) => Container(
      color: Colors.white,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 90),
        children: children,
      ),
);
}
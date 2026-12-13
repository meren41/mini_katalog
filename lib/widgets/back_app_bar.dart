import 'package:flutter/material.dart';

/// Sol üstte "< Başlık" şeklinde geri butonu olan sade AppBar.
class BackAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String label;
  final List<Widget>? actions;

  const BackAppBar({super.key, required this.label, this.actions});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      titleSpacing: 8,
      actions: actions,
      title: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: () => Navigator.pop(context),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [const Icon(Icons.chevron_left, size: 26), Text(label)],
          ),
        ),
      ),
    );
  }
}

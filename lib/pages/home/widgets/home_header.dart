import 'package:flutter/material.dart';

import '../../../widgets/brand_mark.dart';

class HomeHeader extends StatelessWidget implements PreferredSizeWidget {
  const HomeHeader({super.key, required this.onEventsTap});

  final VoidCallback onEventsTap;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      titleSpacing: 16,
      title: const Row(
        children: [
          BrandMark(size: 34),
          SizedBox(width: 10),
          Text('镜湖-hub', style: TextStyle(fontWeight: FontWeight.w900)),
        ],
      ),
      actions: [
        IconButton(
          tooltip: '近期赛事',
          onPressed: onEventsTap,
          icon: const Icon(Icons.emoji_events_outlined),
        ),
      ],
    );
  }
}

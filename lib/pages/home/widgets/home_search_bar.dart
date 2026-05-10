import 'package:flutter/material.dart';

class HomeSearchBar extends StatelessWidget {
  const HomeSearchBar({super.key, required this.onChanged});

  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return TextField(
      onChanged: (value) => onChanged(value.trim()),
      decoration: const InputDecoration(
        prefixIcon: Icon(Icons.search),
        hintText: '搜索帖子、标签、队伍',
      ),
    );
  }
}

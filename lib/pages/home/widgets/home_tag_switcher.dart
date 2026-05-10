import 'package:flutter/material.dart';

import '../../../widgets/hub_tag.dart';

class HomeTagSwitcher extends StatelessWidget {
  const HomeTagSwitcher({
    super.key,
    required this.values,
    required this.selected,
    required this.onSelected,
  });

  final List<String> values;
  final String selected;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: values
            .map(
              (value) => Padding(
                padding: const EdgeInsets.only(right: 8),
                child: HubTag(
                  value,
                  selected: value == selected,
                  onTap: () => onSelected(value),
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}

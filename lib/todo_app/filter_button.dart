import 'package:flutter/material.dart';
import 'task.dart';

class FilterButton extends StatelessWidget {
  final String text;
  final Filter filter;
  final Filter selectedFilter;
  final bool isDark;
  final Function(Filter) onTap;

  const FilterButton({
    super.key,
    required this.text,
    required this.filter,
    required this.selectedFilter,
    required this.isDark,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    bool active = selectedFilter == filter;
    Color bg = active
        ? Colors.blue
        : (isDark ? Colors.grey[800]! : Colors.grey[200]!);
    Color txt = active ? Colors.white : (isDark ? Colors.white70 : Colors.black54);

    return Expanded(
      child: GestureDetector(
        onTap: () => onTap(filter),
        child: Container(
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(vertical: 12),
          margin: const EdgeInsets.symmetric(horizontal: 5),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            text,
            style: TextStyle(
              color: txt,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';

class CustomFilterChip extends StatefulWidget {
  const CustomFilterChip({
    super.key,
    required this.label,
    this.isSelected = false,
    this.sortDescending,
    this.onTap,
  });
  final String label;
  final bool isSelected;
  final bool? sortDescending;
  final Function(bool?)? onTap;

  @override
  State<CustomFilterChip> createState() => _CustomFilterChipState();
}

class _CustomFilterChipState extends State<CustomFilterChip> {
  final ValueNotifier<bool?> _sortDescending = ValueNotifier<bool?>(null);

  @override
  void initState() {
    super.initState();
    _sortDescending.value = widget.sortDescending;
  }

  @override
  void didUpdateWidget(covariant CustomFilterChip oldWidget) {
    super.didUpdateWidget(oldWidget);
    _sortDescending.value = widget.sortDescending;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (_sortDescending.value == null || _sortDescending.value == false) {
          _sortDescending.value = true;
        } else {
          _sortDescending.value = false;
        }
        widget.onTap?.call(_sortDescending.value);
      },
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: widget.isSelected ? Colors.black : Colors.transparent,
          borderRadius: BorderRadius.circular(20.0),
          border: Border.all(
            color: Colors.grey.withValues(alpha: 0.3),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 6.0),
          child: ValueListenableBuilder(
              valueListenable: _sortDescending,
              builder: (context, descending, __) {
                return Row(
                  spacing: 6.0,
                  children: [
                    Text(
                      widget.label,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          color: widget.isSelected
                              ? Colors.white
                              : Colors.black87),
                    ),
                    if (widget.isSelected)
                      Icon(
                        descending == false
                            ? Icons.arrow_downward
                            : Icons.arrow_upward,
                        size: 14.0,
                        color: Colors.white,
                      ),
                  ],
                );
              }),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

class CNavigationBar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onTap;
  final double height;

  const CNavigationBar({
    super.key,
    required this.selectedIndex,
    required this.onTap,
    this.height = 64,
});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    final bg = scheme.surfaceContainerLowest;
    final selector = scheme.onSurface;
    final selectedIcon = bg;
    final unselectedIcon = scheme.onSurface;

    return SafeArea(
      top: false,
      child: SizedBox(
        height: height,
        child: DecoratedBox(
          decoration: BoxDecoration(color: bg),
          child: LayoutBuilder(
              builder: (context, constraints) {
                final w = constraints.maxWidth / 3;

                return Stack(
                  children: [
                    AnimatedPositioned(
                      duration: const Duration(milliseconds: 250),
                      curve: Curves.easeOut,
                      left: selectedIndex * w,
                      top: 0,
                      width: w,
                      height: height,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: selector,
                          borderRadius: BorderRadius.zero,
                        )
                      ),
                    ),


                    Row(
                      children: [
                        _NavigationBarItem(
                          icon: Icons.settings,
                          isSelected: selectedIndex == 0,
                          selectedColor: selectedIcon,
                          unselectedColor: unselectedIcon,
                          onTap: () => onTap(0),
                        ),
                        _NavigationBarItem(
                          icon: Icons.home,
                          isSelected: selectedIndex == 1,
                          selectedColor: selectedIcon,
                          unselectedColor: unselectedIcon,
                          onTap: () => onTap(1),
                        ),
                        _NavigationBarItem(
                          icon: Icons.calendar_month,
                          isSelected: selectedIndex == 2,
                          selectedColor: selectedIcon,
                          unselectedColor: unselectedIcon,
                          onTap: () => onTap(2),
                        ),
                      ],
                    )
                  ],
                );
              }
              ),
        ),
      ),
    );
  }
}

class _NavigationBarItem extends StatelessWidget {
  final IconData icon;
  final bool isSelected;
  final Color selectedColor;
  final Color unselectedColor;
  final VoidCallback onTap;

  const _NavigationBarItem({
    required this.icon,
    required this.isSelected,
    required this.selectedColor,
    required this.unselectedColor,
    required this.onTap,
});

  @override
  Widget build(BuildContext context) {
    final color = isSelected ? selectedColor : unselectedColor;

    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Center(
          child: Icon(icon, color: color),
        ),
      )
    );
  }
}
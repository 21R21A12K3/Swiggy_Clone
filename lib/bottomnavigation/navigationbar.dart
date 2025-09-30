import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';

class CustomBottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onTapped;

  const CustomBottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onTapped,
  });

  @override
  Widget build(BuildContext context) {
    final Color selectedColor = Colors.deepOrange;
    final Color unselectedColor = Colors.grey[600]!;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Colors.grey[200]!, width: 1)),
      ),
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(
            icon: LucideIcons.arrow_left,
            label: 'Home',
            index: 0,
            selectedIndex: selectedIndex,
            selectedColor: selectedColor,
            unselectedColor: unselectedColor,
            onTap: onTapped,
          ),
          _buildNavItem(
            icon: LucideIcons.soup,
            label: 'Food',
            index: 1,
            selectedIndex: selectedIndex,
            selectedColor: selectedColor,
            unselectedColor: unselectedColor,
            onTap: onTapped,
          ),
          GestureDetector(
            onTap: () => onTapped(2),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Stack(
                  alignment: Alignment.topRight,
                  children: [
                    Icon(
                      LucideIcons.zap,
                      size: 25,
                      color: selectedIndex == 2
                          ? selectedColor
                          : unselectedColor,
                    ),
                    Positioned(
                      top: 2,
                      right: 0,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 4,
                          vertical: 1,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(7),
                        ),
                        child: const Text(
                          "10 min",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 5,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  'Bolt',
                  style: TextStyle(
                    fontSize: 10,
                    color: selectedIndex == 2 ? selectedColor : unselectedColor,
                    fontWeight: selectedIndex == 2
                        ? FontWeight.bold
                        : FontWeight.normal,
                  ),
                ),
              ],
            ),
          ),
          _buildNavItem(
            icon: LucideIcons.percent,
            label: '99 store',
            index: 3,
            selectedIndex: selectedIndex,
            selectedColor: selectedColor,
            unselectedColor: unselectedColor,
            onTap: onTapped,
            customIcon: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '99',
                  style: TextStyle(
                    color: selectedIndex == 3 ? selectedColor : unselectedColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(width: 2),
                Icon(
                  LucideIcons.store,
                  size: 25,
                  color: selectedIndex == 3 ? selectedColor : unselectedColor,
                ),
              ],
            ),
          ),
          _buildNavItem(
            icon: LucideIcons.dumbbell,
            label: 'High Protein',
            index: 4,
            selectedIndex: selectedIndex,
            selectedColor: selectedColor,
            unselectedColor: unselectedColor,
            onTap: onTapped,
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required String label,
    required int index,
    required int selectedIndex,
    required Color selectedColor,
    required Color unselectedColor,
    required Function(int) onTap,
    Widget? customIcon,
  }) {
    return GestureDetector(
      onTap: () => onTap(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          customIcon ??
              Icon(
                icon,
                size: 20,
                color: selectedIndex == index ? selectedColor : unselectedColor,
              ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              fontFamily: 'poppins',
              color: selectedIndex == index ? selectedColor : unselectedColor,
              fontWeight: selectedIndex == index
                  ? FontWeight.bold
                  : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}

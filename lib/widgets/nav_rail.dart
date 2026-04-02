import 'package:flutter/material.dart';

class CustomNavRail extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;

  const CustomNavRail({
    super.key,
    required this.selectedIndex,
    required this.onDestinationSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 56,
      color: const Color(0xFF0E0E0E), // surface_container_lowest
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildRailIcon(
            icon: Icons.access_time_filled,
            index: 0,
          ),
          const SizedBox(height: 32),
          _buildRailIcon(
            icon: Icons.timer,
            index: 1,
          ),
          const SizedBox(height: 32),
          _buildRailIcon(
            icon: Icons.av_timer,
            index: 2,
          ),
        ],
      ),
    );
  }

  Widget _buildRailIcon({required IconData icon, required int index}) {
    final isSelected = selectedIndex == index;
    final color = isSelected ? const Color(0xFFFFFFFF) : const Color(0xFFADABAA);

    return GestureDetector(
      onTap: () => onDestinationSelected(index),
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 56,
        height: 56,
        child: Stack(
          alignment: Alignment.center,
          children: [
            if (isSelected)
              Positioned(
                left: 4,
                child: Container(
                  width: 4,
                  height: 4,
                  decoration: const BoxDecoration(
                    color: Color(0xFFFFFFFF),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            Icon(
              icon,
              color: color,
              size: 28,
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:useful_app/presentation/screens/main_layout/widgets/chevron_tab.dart';

class MainNavigationBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const MainNavigationBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // 1. Combine labels and icons into a single list of data maps
    final List<Map<String, dynamic>> navItems = [
      {'label': 'Home/\nCalendar', 'icon': Icons.calendar_month},
      {'label': 'Timetable', 'icon': Icons.schedule},
      {'label': 'Friends/\nChat', 'icon': Icons.chat},
      {'label': 'Bookings/\nOrg', 'icon': Icons.business_center},
      {'label': 'Profile', 'icon': Icons.person},
    ];

    const double overlapAmount = 15.0;

    return Container(
      color: Theme.of(context).colorScheme.secondary,
      height: 65, // 2. Bumped height slightly to 65 to fit icons + text cleanly
      child: LayoutBuilder(
        builder: (context, constraints) {
          final double totalWidth = constraints.maxWidth;
          final int count = navItems.length;

          final double tabWidth =
              (totalWidth + (overlapAmount * (count - 1))) / count;

          return Stack(
            children: List.generate(count, (index) {
              final double leftPosition = index * (tabWidth - overlapAmount);

              return Positioned(
                left: leftPosition,
                width: tabWidth,
                top: 0,
                bottom: 0,
                child: ChevronTab(
                  label: navItems[index]['label'],
                  icon: navItems[index]['icon'], // 3. Pass the icon data here
                  isSelected: currentIndex == index,
                  onTap: () => onTap(index),
                  isFirst: index == 0,
                  isLast: index == count - 1,
                ),
              );
            }),
          );
        },
      ),
    );
  }
}

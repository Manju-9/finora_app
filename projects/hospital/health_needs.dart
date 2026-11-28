// import 'dart:nativewrappers/_internal/vm/bin/vmservice_io.dart';

import 'package:flutter/material.dart';

class HealthNeeds extends StatelessWidget {
  const HealthNeeds({super.key});

  @override
  Widget build(BuildContext context) {
    List<CustomIcon> customIcons = [
      CustomIcon(icon: "assets/images/blackpanther.jpg", name: "Appointment"),
      CustomIcon(icon: "assets/images/captionam.jpg", name: "Hospital"),
      CustomIcon(icon: "assets/images/endgame.jpg", name: "covid-19"),
      CustomIcon(icon: "assets/images/infinitywar.jpg", name: "More"),
    ];
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(customIcons.length, (index) {
        return Column(
          children: [
            Container(
              width: 60,
              height: 60,
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Theme.of(
                  context,
                ).colorScheme.primaryContainer.withValues(alpha: 0.4),
              ),
              child: Image.asset(customIcons[index].icon),
            ),
            SizedBox(height: 6),
            Text(customIcons[index].name),
          ],
        );
      }),
    );
  }
}

class CustomIcon {
  final String icon;
  final String name;
  CustomIcon({required this.icon, required this.name});
}

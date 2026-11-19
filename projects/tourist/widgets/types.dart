import 'package:flutter/material.dart';

class TypesWidget extends StatelessWidget {
  const TypesWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            categoryButton("🏖️", "Beach"),
            const SizedBox(width: 10),
        
            categoryButton("🏔️", "Mountain"),
            const SizedBox(width: 10),
        
            categoryButton("🏜️", "Desert"),
            const SizedBox(width: 10),
        
            categoryButton("🏙️", "City"),
            const SizedBox(width: 10),
        
            categoryButton("🌲", "Forest"),
            const SizedBox(width: 10),
        
            categoryButton("🏝️", "Island"),
            const SizedBox(width: 10),
        
            categoryButton("🏕️", "Camping"),
            const SizedBox(width: 10),
        
            categoryButton("🏛️", "Historical"),
            const SizedBox(width: 10),
        
            categoryButton("🌊", "Waterfall"),
            const SizedBox(width: 10),
        
            categoryButton("🎡", "Adventure"),
          ],
        ),
      ),
    );
  }

  // This function must be inside the class
  Widget categoryButton(String icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [Text(icon), const SizedBox(width: 5), Text(text)],
      ),
    );
  }
}

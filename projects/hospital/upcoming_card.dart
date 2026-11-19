import 'package:flutter/material.dart';


class UpcomingCard extends StatelessWidget {
  const UpcomingCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 150,
      padding: EdgeInsets.symmetric(vertical: 22,horizontal: 20),
      decoration: BoxDecoration(
        color: Theme.of(context).primaryColor.withValues(alpha: 0.8),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(
              "assets/images/avengers.jpg",
              width:45,
              height:45,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(width: 14,),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 5),
                  child: Text("Dr.Ayinala Manjusha",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color:Colors.white,
                  ),
                  ),
                ),
                Text(
                  "Dental Specialist",
                  style: TextStyle(
                    color: Colors.white
                  ),
                ),
                SizedBox(height: 18,),
                Container(
                  padding: EdgeInsets.symmetric(vertical: 6,horizontal: 8.0),
                  decoration: BoxDecoration(
                    color: Colors.white10,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.calendar_today_outlined,
                        size: 18,
                        color: Colors.white,
                      ),
                      Padding(
                        padding: EdgeInsets.only(right: 14.0,left: 6),
                        child: Text(
                          "Today",
                          style: TextStyle(
                            color: Colors.white,
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(right: 8.0),
                        child: Icon(
                          Icons.access_time,
                          size: 18,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        "14:30 - 15:30 AM",
                        style: TextStyle(
                          color: Colors.white,
                        ),
            
                      ),
                    ],
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
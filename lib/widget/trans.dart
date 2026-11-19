import 'package:flutter/material.dart';

class TransWidget extends StatelessWidget {
  const TransWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 70,
          width: 350,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: const Color.fromARGB(255, 143, 101, 126),
          ),
          child: Row(
            children: [
              Icon(Icons.shopping_cart, size: 50),
              Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Shopping',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      Text('South City Mall', style: TextStyle(fontSize: 10)),
                    ],
                  ),
                  Padding(padding: EdgeInsets.only(left: 130)),
                  Text(
                    '500.00',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w400),
                  ),
                ],
              ),
            ],
          ),
        ),
        SizedBox(height: 20),
        Container(
          height: 70,
          width: 350,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: const Color.fromARGB(255, 132, 131, 74),
          ),
          child: Row(
            children: [
              Icon(Icons.food_bank, size: 50),
              Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Food',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      Text(
                        'Paradise Restaurant',
                        style: TextStyle(fontSize: 10),
                      ),
                    ],
                  ),
                  Padding(padding: EdgeInsets.only(left: 120)),
                  Text(
                    '200.00',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w400),
                  ),
                ],
              ),
            ],
          ),
        ),
        SizedBox(height: 20),
        Container(
          height: 70,
          width: 350,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: const Color.fromARGB(255, 128, 125, 124),
          ),
          child: Row(
            children: [
              Icon(Icons.emoji_transportation, size: 50),
              Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Transport',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      Text('Petrol Bunk', style: TextStyle(fontSize: 10)),
                    ],
                  ),
                  Padding(padding: EdgeInsets.only(left: 120)),
                  Text(
                    '100.00',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w400),
                  ),
                ],
              ),
            ],
          ),
        ),
        SizedBox(height: 20),
        Container(
          height: 70,
          width: 350,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: const Color.fromARGB(255, 115, 135, 115),
          ),
          child: Row(
            children: [
              Icon(Icons.money_rounded, size: 50),
              Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'EMI',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      Text('EMI', style: TextStyle(fontSize: 10)),
                    ],
                  ),
                  Padding(padding: EdgeInsets.only(left: 180)),
                  Text(
                    '100.00',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w400),
                  ),
                ],
              ),
            ],
          ),
        ),
        SizedBox(height: 20),
        Container(
          height: 70,
          width: 350,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: const Color.fromARGB(255, 102, 110, 129),
          ),
          child: Row(
            children: [
              Icon(Icons.home, size: 50),
              Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Insurance',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      Text('kotak bank', style: TextStyle(fontSize: 10)),
                    ],
                  ),
                  Padding(padding: EdgeInsets.only(left: 120)),
                  Text(
                    '100.00',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w400),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

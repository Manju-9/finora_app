import 'package:flutter/material.dart';

class BalanceWidget extends StatelessWidget {
  const BalanceWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        height: 200,
        width: 350,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(40),
          color: const Color.fromARGB(255, 196, 227, 221),
        ),
        child: Column(
          children: [
            SizedBox(height: 20),
            Text('Total Balance',
            style: TextStyle(
              fontSize: 15,
            )
            ),
            Text('10,00,000',
            style: TextStyle(
              fontSize: 50,
              fontWeight: FontWeight.bold,
              fontStyle: FontStyle.normal,
              )
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Column(
                  children: [
                    Text('Income:',
                      style: TextStyle(
                        fontSize: 10,
                      ),
                    ),
                    Row(
                      children: [
                        Icon(Icons.arrow_upward_rounded, color: Colors.green),
                        Text('5,00,000',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold
                        ),
                        ),
                      ],
                    )
                  ],
                ),
                SizedBox(width: 20,),
                 Column(
                   children: [
                     Text('Expenses:',
                      style: TextStyle(
                        fontSize: 10,
                      ),
                    ),
                     Row(
                       children: [
                         Icon(Icons.arrow_downward_rounded, color: Colors.red),
                         Text('50,000',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold
                          ),
                        ),
                       ],
                     ),
                   ],
                 ),
              ],
            ),
          ],
        ),
      )
    );
  }
}
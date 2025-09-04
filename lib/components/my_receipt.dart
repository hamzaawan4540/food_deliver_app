import 'package:flutter/material.dart';
import 'package:food__delivery/model/restaurant.dart';
import 'package:provider/provider.dart';

class MyReceipt extends StatelessWidget {
  const MyReceipt({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 25, right: 25, bottom: 25, top: 50),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Thank you for your order!"),
            SizedBox(height: 25),
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Theme.of(context).colorScheme.secondary,
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Consumer<Restaurant>(
                    builder: (context, restaurant, child) =>
                        Text(restaurant.displayCartReceipt()),
                  ),
                ),
              ),
            ),
            SizedBox(height: 25),
            Text("Estimated delivery time is: 4:10 PM"),
          ],
        ),
      ),
    );
  }
}

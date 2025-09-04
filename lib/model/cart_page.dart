import 'package:flutter/material.dart';
import 'package:food__delivery/components/my_button.dart';
import 'package:food__delivery/components/my_cart_tile.dart';
import 'package:food__delivery/model/restaurant.dart';
import 'package:food__delivery/pages/payment_page.dart';
import 'package:provider/provider.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<Restaurant>(
      builder: (context, restaurant, child) {
        // cart
        final userCart = restaurant.cart;

        // scafford Ui
        return Scaffold(
          appBar: AppBar(
            title: Center(child: Text("Cart")),
            backgroundColor: Colors.transparent,
            foregroundColor: Theme.of(context).colorScheme.inversePrimary,
            actions: [
              // clear all cart
              IconButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: Text("Are you sure you want to clear the cart?"),
                      actions: [

                        // cancle button 
                        TextButton(onPressed: () => Navigator.pop(context), child: Text("Cancle")),

                        // yes button 
                      TextButton(onPressed: () {  Navigator.pop(context);
                      restaurant.clearCart();
                      },
                      
                      
                       child: Text("Yes")),
                      ],
                    ),
                  );
                },
                icon: Icon(Icons.delete),
              ),
            ],
          ),
          body: Column(
            children: [

              // list of cart
              Expanded(
                child: Column(
                  children: [
                  userCart.isEmpty?  Expanded(child: Center(child: Text("Cart is empty..."))):
                   Expanded(
                      child: ListView.builder(
                        itemCount: userCart.length,
                        itemBuilder: (context, index) {
                          // get Individual cart Item
                          final cartItem = userCart[index];
                
                          // return cartTile UI
                          return MyCartTile(cartItem: cartItem);
                        },
                      ),
                    ),
                  ],
                ),
              ),

              // button to pay 

              MyButton(onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => PaymentPage()));
              } , text: " GO to checkOut",
              ),
              SizedBox(height: 25,),
            ],
          ),
        );
      },
    );
  }
}

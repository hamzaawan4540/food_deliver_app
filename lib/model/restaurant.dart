
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:food__delivery/model/cart_item.dart';
import 'package:intl/intl.dart';

import 'food.dart';

class Restaurant extends ChangeNotifier {
  // list of food menu
  final List<Food> _menu = [
    // burgers
    Food(
      name: "Classic Cheeseburger",
      description:
          "A juicy beef patty with melted cheddar, lettuce , tomato, and a hint of onion and pickle.",
      imagePath: "lib/images/burgers/cheese_burger.jpg",
      prices: 299,
      category: FoodCategory.burgers,
      availableAddons: [
        Addon(name: "Extra cheese", price: 199),
        Addon(name: "Bacon", price: 149),
        Addon(name: "Avocado", price: 399),
      ],
    ),
    Food(
      name: "BBQ Bachon Burger",
      description:
          "Smoky BBQ sauce, crispy bacon, onion rings make this beef burger a sacory delight.",
      imagePath: "lib/images/burgers/bbq_burger.jpg",
      prices: 1999,
      category: FoodCategory.burgers,
      availableAddons: [
        Addon(name: "Grilled Onions", price: 199),
        Addon(name: "Jalapenos", price: 349),
        Addon(name: "Extra BBQ sauc", price: 599),
      ],
    ),
    Food(
      name: "Veggie Burger",
      description:
          "A hearty veggie patty topped with fresh avocade, lettuce and tamato, served on a whole family.",
      imagePath: "lib/images/burgers/vege_burger.jpg",
      prices: 799,
      category: FoodCategory.burgers,
      availableAddons: [
        Addon(name: "Vegan Cheese", price: 199),
        Addon(name: "Grilled Mushroom", price: 149),
        Addon(name: "Hummus Spread", price: 699),
      ],
    ),

    // salads
    Food(
      name: "Caesar Salad",
      description:
          "Crisp romaine lettuce, parmesan cheese, croutons, and Caesar dressing .",
      imagePath: "lib/images/salads/caesar_salad.jpg",
      prices: 1499,
      category: FoodCategory.salads,
      availableAddons: [
        Addon(name: "Grilled chicken", price: 499),
        Addon(name: "Anchovies", price: 649),
        Addon(name: "Extra Permesan", price: 999),
      ],
    ),
    Food(
      name: "Greek Salad",
      description:
          "Tomatoes , cucumbers, red onions , olivesfeta cheese with oliveoil and herbs .",
      imagePath: "lib/images/salads/greek_salad.jpg",
      prices: 1399,
      category: FoodCategory.salads,
      availableAddons: [
        Addon(name: "Avocado", price: 499),
        Addon(name: "Feta Cheese", price: 649),
        Addon(name: "Grilled Chicken", price: 999),
      ],
    ),

    // sides
    Food(
      name: " Sweet Patoto Fries",
      description: "Crispy sweet patato fries with a touch of salt .",
      imagePath: "lib/images/sides/sweet_patoto_fries.jpg",
      prices: 1499,
      category: FoodCategory.sides,
      availableAddons: [
        Addon(name: "heese Sauce", price: 499),
        Addon(name: "Truffle Oil", price: 649),
        Addon(name: "Cajum Spice", price: 999),
      ],
    ),
    Food(
      name: " Simple Fries",
      description: "Golden and crisoy Patoto Fries .",
      imagePath: "lib/images/sides/simple_fries.jpg",
      prices: 799,
      category: FoodCategory.sides,
      availableAddons: [
        Addon(name: "Ranch Dip", price: 399),
        Addon(name: "Spicy", price: 349),
        Addon(name: "Permesan Dust", price: 599),
      ],
    ),

    // deserts
    Food(
      name: "Chocolate Brownie",
      description:
          "Rich and fadgy chocolate brownie, with chunks of chocolate.",
      imagePath: "lib/images/desserts/chocolate_brownie.jpg",
      prices: 899,
      category: FoodCategory.desserts,
      availableAddons: [
        Addon(name: "Vanilla Ice Cream", price: 499),
        Addon(name: "Hot fudge", price: 649),
        Addon(name: "Whipped Cream", price: 999),
      ],
    ),
    Food(
      name: "Cream chocolate",
      description:
          "A delectable white cream cake with a warm , gooey chocolate lava center .",
      imagePath: "lib/images/desserts/cheese_cake.jpg",
      prices: 1199,
      category: FoodCategory.desserts,
      availableAddons: [
        Addon(name: "Raspberry Sauce  ", price: 499),
        Addon(name: "Cream Cheese Icing", price: 649),
        Addon(name: "Chocolate Sprinkless", price: 999),
      ],
    ),

    // drinks
    Food(
      name: "7UP Can",
      description:
          "Refreshing lemonade made with real lemons and a touch of sweetness",
      imagePath: "lib/images/drink/7UP-CAN.jpg",
      prices: 599,
      category: FoodCategory.drinks,
      availableAddons: [
        Addon(name: "Strawberry Flavor", price: 499),
        Addon(name: "Mint Leaves", price: 649),
        Addon(name: "Ginger zest", price: 999),
      ],
    ),
  ];

  // user cart
  final List<CartItem> _cart = [];

  // delivery adress (which user can change / update)

  String _deliveryAdress = 'Block B House no 6';
  /* 
  
  G E T T E R S

  */

  List<Food> get menu => _menu;
  List<CartItem> get cart => _cart;
  String get deliveryAdress => _deliveryAdress;
  /* 
  
   O P R T A T I O N S

  */

  // add to cart
  void addToCart(Food food, List<Addon> selectedAddons) {
    // see if there is a cart item already with the same food and selected addons
    CartItem? cartItem = _cart.firstWhereOrNull((item) {
      // check if the food itmes are same
      bool isSameFood = item.food == food;

      // check if the list of selected items are same
      bool isSameAddons = ListEquality().equals(
        item.selectedAddons,
        selectedAddons,
      );
      return isSameFood && isSameAddons;
    });

    // if item already exists, increase it's quantity
    if (cartItem != null) {
      cartItem.quantity++;
    }
    // otherWise , add a new cart item to the cart
    else {
      _cart.add(CartItem(food: food, selectedAddons: selectedAddons));
    }
    notifyListeners();
  }

  // remove from cart
  void removeFromCart(CartItem cartItem) {
    int cartIndex = _cart.indexOf(cartItem);

    if (cartIndex != -1) {
      if (_cart[cartIndex].quantity > 1) {
        _cart[cartIndex].quantity--;
      } else {
        _cart.removeAt(cartIndex);
      }
    }
    notifyListeners();
  }

  // get total price of cart
  double getTotalPrice() {
    double total = 0.0;

    for (CartItem cartItem in _cart) {
      double itemTotal = cartItem.food.prices;

      for (Addon addon in cartItem.selectedAddons) {
        itemTotal += addon.price;
      }
      total += itemTotal * cartItem.quantity;
    }
    return total;
  }

  // get totel price of cart
  int getTotalItemCount() {
    int totalItemCount = 0;

    for (CartItem cartItem in _cart) {
      totalItemCount += cartItem.quantity;
    }
    return totalItemCount;
  }

  // clear cart
  void clearCart() {
    _cart.clear();
    notifyListeners();
  }

  // update delivery adress
  void updateDeliveryAdress(String newAdress) {
    _deliveryAdress = newAdress;
    notifyListeners();
  }
  /*
    
    H E L P E R S 

    */

  // generate a receipt
  String displayCartReceipt() {
    final receipt = StringBuffer();
    receipt.writeln("Here's Your receipt");
    receipt.writeln();

    // format the date to include up to second only
    String formattedDate = DateFormat(
      'yyyy-MM-dd HH:mm:ss',
    ).format(DateTime.now());

    receipt.writeln(formattedDate);
    receipt.writeln();
    receipt.writeln("--------");

    // ignore: non_constant_identifier_names
    for (final CartItem in _cart) {
      receipt.writeln(
        "${CartItem.quantity} x ${CartItem.food.name} - ${_formatPrice(CartItem.food.prices)}",
      );
      if (CartItem.selectedAddons.isNotEmpty) {
        receipt.writeln("Add-ons: ${_formatAddons(CartItem.selectedAddons)}");
      }
      receipt.writeln();
    }
    receipt.writeln("----------");
    receipt.writeln();
    receipt.writeln("Totel Items: ${getTotalItemCount()}");
    receipt.writeln("Totel Price: ${_formatPrice(getTotalPrice())}");
    receipt.writeln("Delivering to: $deliveryAdress");


    return receipt.toString();
  }

  // format double value into money
  String _formatPrice(double price) {
    return "Rs $price ";
  }

  // format list of addons into a string summary
  String _formatAddons(List<Addon> addons) {
    return addons
        .map((addon) => "${addon.name}(${_formatPrice(addon.price)})")
        .join(", ");
  }
}

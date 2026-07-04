import '../models/cart_item.dart';

class CartService {
  // This holds your active items while the app is running
  static final List<CartItem> cartItems = [];

  // Adds an item to the list
  static void addItem(CartItem item) {
    cartItems.add(item);
  }

  // Counts how many items are in the cart
  static int get count => cartItems.length;
}

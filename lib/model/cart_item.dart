import 'product.dart';

class CartItem {
  final Product product;
  final int quantity;

  CartItem({
    required this.product,
    required this.quantity,
  });

  // Hitung total harga untuk item ini
  double get totalPrice => product.price * quantity;
}

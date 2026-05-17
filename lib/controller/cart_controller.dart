import 'package:get/get.dart';
import '../model/cart_item.dart';
import '../model/product.dart';

class CartController extends GetxController {
  // State (variabel reaktif)
  final RxList<CartItem> _cartItems = <CartItem>[].obs;

  // Getter
  List<CartItem> get cartItems => _cartItems;
  int get cartItemCount => _cartItems.length;

  // Hitung total harga semua item di keranjang
  double get totalPrice {
    double total = 0;
    for (var item in _cartItems) {
      total += item.totalPrice;
    }
    return total;
  }

  // Method untuk menambah produk ke keranjang
  void addToCart(Product product) {
    // Cek apakah produk sudah ada di keranjang
    final existingItemIndex = _cartItems.indexWhere(
      (item) => item.product.id == product.id,
    );

    if (existingItemIndex >= 0) {
      // Jika sudah ada, tambah kuantitasnya
      final existingItem = _cartItems[existingItemIndex];
      _cartItems[existingItemIndex] = CartItem(
        product: existingItem.product,
        quantity: existingItem.quantity + 1,
      );
    } else {
      // Jika belum ada, tambah item baru
      _cartItems.add(CartItem(
        product: product,
        quantity: 1,
      ));
    }

    // Update reactive list
    _cartItems.refresh();
    Get.snackbar(
      'Berhasil',
      '${product.title} ditambahkan ke keranjang',
      duration: const Duration(seconds: 2),
    );
  }

  // Method untuk menghapus produk dari keranjang
  void removeFromCart(int productId) {
    _cartItems.removeWhere((item) => item.product.id == productId);
    _cartItems.refresh();
    Get.snackbar(
      'Dihapus',
      'Produk dihapus dari keranjang',
      duration: const Duration(seconds: 2),
    );
  }

  // Method untuk mengurangi kuantitas item
  void decreaseQuantity(int productId) {
    final itemIndex = _cartItems.indexWhere(
      (item) => item.product.id == productId,
    );

    if (itemIndex >= 0) {
      final item = _cartItems[itemIndex];
      if (item.quantity > 1) {
        _cartItems[itemIndex] = CartItem(
          product: item.product,
          quantity: item.quantity - 1,
        );
      } else {
        removeFromCart(productId);
      }
      _cartItems.refresh();
    }
  }

  // Method untuk menambah kuantitas item
  void increaseQuantity(int productId) {
    final itemIndex = _cartItems.indexWhere(
      (item) => item.product.id == productId,
    );

    if (itemIndex >= 0) {
      final item = _cartItems[itemIndex];
      _cartItems[itemIndex] = CartItem(
        product: item.product,
        quantity: item.quantity + 1,
      );
      _cartItems.refresh();
    }
  }

  // Method untuk menghapus semua item di keranjang
  void clearCart() {
    _cartItems.clear();
    Get.snackbar(
      'Keranjang',
      'Keranjang dikosongkan',
      duration: const Duration(seconds: 2),
    );
  }

  // Cek apakah produk sudah ada di keranjang
  bool isProductInCart(int productId) {
    return _cartItems.any((item) => item.product.id == productId);
  }
}

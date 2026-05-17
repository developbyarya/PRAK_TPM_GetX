# 🚀 Quick Reference Guide - Shopping Cart Feature

## Essential Code Snippets

### 1️⃣ Add Product to Cart (ProductDetailPage)

```dart
final CartController cartController = Get.find<CartController>();

ElevatedButton(
  onPressed: () => cartController.addToCart(product),
  child: const Text('Tambahkan ke Keranjang'),
)
```

### 2️⃣ Cart Badge in AppBar (ProductPage)

```dart
Obx(() => 
  cartController.cartItemCount > 0
    ? Positioned(
        right: 8,
        top: 8,
        child: Container(
          decoration: BoxDecoration(
            color: Colors.red,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text('${cartController.cartItemCount}'),
        ),
      )
    : SizedBox.shrink()
)
```

### 3️⃣ Navigate to Cart

```dart
Get.toNamed(AppRoutes.cart)
```

### 4️⃣ CartController Methods

```dart
// Add to cart
cartController.addToCart(product);

// Remove from cart
cartController.removeFromCart(productId);

// Increase/Decrease quantity
cartController.increaseQuantity(productId);
cartController.decreaseQuantity(productId);

// Clear entire cart
cartController.clearCart();

// Get data
int itemCount = cartController.cartItemCount;
double total = cartController.totalPrice;
List<CartItem> items = cartController.cartItems;
```

---

## 📁 File Locations

| Feature | File |
|---------|------|
| **Cart Data Model** | `lib/model/cart_item.dart` |
| **Cart State Logic** | `lib/controller/cart_controller.dart` |
| **Cart Display Page** | `lib/view/pages/cart_page.dart` |
| **Cart Item Widget** | `lib/view/widgets/cart_item_card.dart` |
| **Product Detail (with button)** | `lib/view/pages/product_detail_page.dart` |
| **Product Page (with badge)** | `lib/view/pages/product_page.dart` |
| **Routes Config** | `lib/routes/app_routes.dart` |
| **Pages & Bindings** | `lib/routes/app_pages.dart` |

---

## 🎯 Feature Checklist

- ✅ CartController with RxList
- ✅ Add to cart functionality
- ✅ Remove from cart functionality
- ✅ Update quantity methods
- ✅ Total price calculation
- ✅ "Tambahkan ke Keranjang" button
- ✅ Cart badge with item count
- ✅ Reactive badge with Obx()
- ✅ CartPage display
- ✅ Cart item management
- ✅ Checkout simulation
- ✅ Empty state handling
- ✅ Named routing (/cart)
- ✅ Dependency injection (CartBinding)
- ✅ User notifications (Snackbars)

---

## 🔀 Navigation Flow

```
ProductPage (Badge shows count)
    ↓ tap product
ProductDetailPage
    ↓ "Tambahkan ke Keranjang"
CartController.addToCart()
    ↓
Badge updates
    ↓ tap badge
CartPage
    ↓ manage items or checkout
    ↓
Back or Continue Shopping
```

---

## 💡 Key GetX Concepts

| Concept | What It Does |
|---------|-------------|
| `Rx` variables | Make variables reactive (auto-update UI) |
| `Obx()` widget | Rebuilds when Rx variables change |
| `GetxController` | Manages state and business logic |
| `Binding` | Automatically injects dependencies |
| `Get.find()` | Access injected controller |
| `Get.lazyPut()` | Lazy initialize controller |
| `Get.toNamed()` | Navigate using route name |
| `Get.snackbar()` | Show notifications |

---

## 🧪 Test Scenarios

1. **Add Same Product Twice**
   - Expected: Quantity increases, no duplicate item
   
2. **Add Different Products**
   - Expected: Multiple items in cart, correct total

3. **Modify Quantity**
   - Expected: Unit price stays same, subtotal updates, total recalculates

4. **Delete Item**
   - Expected: Item removed, badge updates, total recalculates

5. **Clear Cart**
   - Expected: All items removed, empty state shows

6. **Checkout**
   - Expected: Success message, cart clears

---

## 🐛 Debugging Tips

### Check if CartController is initialized:
```dart
print(Get.find<CartController>().cartItems);
```

### Debug cart state:
```dart
print('Items: ${cartController.cartItemCount}');
print('Total: ${cartController.totalPrice}');
```

### Verify reactive updates:
Use GetX DevTools to monitor state changes in real-time

---

## ⚙️ Common Modifications

### Change cart notification text:
Edit `CartController` methods - find `Get.snackbar()`

### Modify total price format:
In `CartPage`: Change `cartController.totalPrice.toStringAsFixed(2)`

### Update button styling:
Edit `ElevatedButton` in `ProductDetailPage`

### Change badge appearance:
Edit `Container` with badge decoration in `ProductPage`

---

## 📚 Related Documentation

- `SHOPPING_CART_FEATURE.md` - Detailed implementation guide
- `CART_IMPLEMENTATION_SUMMARY.md` - Complete feature overview
- `IMPLEMENTATION_SUMMARY.md` - Original GetX implementation

---

## 🎯 Next Time You Need To:

**Add another controller:**
1. Create `controller/new_controller.dart`
2. Create binding in `app_pages.dart`
3. Register in appropriate binding

**Create a new page:**
1. Create file in `view/pages/`
2. Add route in `AppRoutes`
3. Add GetPage in `AppPages.routes`

**Share data between pages:**
Use `Get.arguments` to pass data via named routes

---

## ✨ You're All Set!

The shopping cart feature is production-ready with:
- ✅ Clean architecture
- ✅ Reactive state management
- ✅ Proper dependency injection
- ✅ User-friendly UI
- ✅ Error handling
- ✅ Complete documentation

Happy coding! 🚀

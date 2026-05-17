# Shopping Cart Feature Implementation

## ✅ Complete Implementation Summary

This document outlines the shopping cart feature added to the GetX application, fulfilling all required criteria from the practical assignment (V. Tugas Praktikum).

---

## 📋 Requirements Checklist

✅ **CartController** - State management for shopping cart items using RxList
✅ **Add to Cart Button** - "Tambahkan ke Keranjang" button on ProductDetailPage
✅ **Cart Badge** - Item count badge on ProductPage AppBar using Obx()
✅ **CartPage** - Display cart items with total price and delete functionality
✅ **Routing** - Named route and Binding for CartPage

---

## 📁 New Files Created

```
lib/
├── model/
│   └── cart_item.dart              # CartItem class (product + quantity)
├── controller/
│   └── cart_controller.dart        # State management for shopping cart
├── view/
│   ├── pages/
│   │   └── cart_page.dart          # Shopping cart display page
│   └── widgets/
│       └── cart_item_card.dart     # Cart item widget with controls
└── routes/
    ├── app_routes.dart (updated)   # Added /cart route
    └── app_pages.dart (updated)    # Added CartPage and CartBinding
```

### **Modified Files**

```
lib/
├── view/
│   └── pages/
│       ├── product_page.dart (updated)        # Added cart badge to AppBar
│       └── product_detail_page.dart (updated) # Added "Tambahkan ke Keranjang" button
```

---

## 🏗️ Architecture

### 1. **CartItem Model** (`model/cart_item.dart`)

Represents a single item in the shopping cart:

```dart
class CartItem {
  final Product product;
  final int quantity;
  
  double get totalPrice => product.price * quantity;
}
```

**Purpose**: Groups product data with quantity for cart management

---

### 2. **CartController** (`controller/cart_controller.dart`)

Core state management for shopping cart functionality:

#### **Reactive Variables**
- `RxList<CartItem> _cartItems` - Observable list of cart items

#### **Key Methods**

| Method | Purpose |
|--------|---------|
| `addToCart(Product)` | Add product to cart (increments qty if exists) |
| `removeFromCart(int productId)` | Remove product completely from cart |
| `increaseQuantity(int productId)` | Increase quantity of item by 1 |
| `decreaseQuantity(int productId)` | Decrease quantity (removes if qty = 1) |
| `clearCart()` | Empty entire shopping cart |
| `isProductInCart(int productId)` | Check if product is already in cart |

#### **Getters**
- `cartItems` - List of cart items
- `cartItemCount` - Total number of items in cart
- `totalPrice` - Calculate sum of all item totals

#### **Features**
✨ Prevents duplicate products (increments quantity instead)
✨ User-friendly snackbar notifications for actions
✨ Reactive updates trigger UI re-renders

---

### 3. **CartPage** (`view/pages/cart_page.dart`)

User interface for shopping cart:

#### **Features**
- **Empty State** - Shows message when cart is empty with "Continue Shopping" button
- **Cart Items List** - Displays all items with CartItemCard widget
- **Reactive UI** - Uses `Obx()` to update when cart changes
- **Summary Section** - Shows total price and action buttons

#### **Bottom Action Bar**
- **"Kosongkan" Button** - Clears cart and returns to products page
- **"Checkout" Button** - Simulates purchase (success message + clears cart)
- **Total Price** - Shows sum of all item subtotals with automatic updates

---

### 4. **CartItemCard Widget** (`view/widgets/cart_item_card.dart`)

Individual cart item display with controls:

#### **Components**
- **Product Image** - Thumbnail (80x80) with error handling
- **Product Info** - Title, unit price, subtotal
- **Quantity Controls**
  - Minus button (decreases quantity)
  - Quantity display
  - Plus button (increases quantity)
- **Delete Button** - Remove item from cart

#### **Design**
- Clean card layout with proper spacing
- Responsive controls
- Image error handling with fallback icon

---

### 5. **ProductDetailPage Updates**

Added CartController integration:

```dart
final CartController cartController = Get.find<CartController>();
```

**"Tambahkan ke Keranjang" Button**
- Full-width button at bottom of product details
- Calls `cartController.addToCart(product)`
- Shows success snackbar notification
- Blue-grey styling consistent with app design

---

### 6. **ProductPage Updates**

Added cart badge to AppBar:

```dart
Stack(
  children: [
    IconButton(icon: shopping_cart),
    Obx(() => Badge with cartItemCount)
  ]
)
```

**Features**
- Shopping cart icon in AppBar
- Red badge shows item count (updates reactively)
- Badge only visible when cart has items
- Tapping icon navigates to cart page via `Get.toNamed(AppRoutes.cart)`

---

### 7. **Routing Updates**

#### **AppRoutes** (`routes/app_routes.dart`)
```dart
static const String cart = '/cart';
```

#### **AppPages** (`routes/app_pages.dart`)

**ProductBinding** - Now includes CartController:
```dart
class ProductBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProductController>(() => ProductController());
    Get.lazyPut<CartController>(() => CartController());
  }
}
```

**CartBinding** - Dedicated binding for CartPage:
```dart
class CartBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CartController>(() => CartController(), fenix: true);
  }
}
```

**Route Definition**:
```dart
GetPage(
  name: AppRoutes.cart,
  page: () => CartPage(),
  binding: CartBinding(),
)
```

---

## 🔄 User Flow

```
ProductPage
    ↓ (tap product card)
ProductDetailPage
    ├─→ "Tambahkan ke Keranjang" button
    │   ↓
    │   CartController.addToCart()
    │   ↓
    │   Badge updates (Obx listens)
    │
    └─→ Back to ProductPage

ProductPage
    ↓ (tap cart icon badge)
CartPage
    ├─→ View all cart items
    ├─→ +/- buttons (quantity controls)
    ├─→ Delete button (remove item)
    ├─→ "Checkout" button (purchase)
    └─→ "Kosongkan" button (clear cart)
```

---

## 🚀 GetX Features Demonstrated

### **State Management with Rx**
- `RxList<CartItem>` for reactive list updates
- Automatic UI refresh when cart changes
- No manual setState() needed

### **Dependency Injection**
- `ProductBinding` - Registers both ProductController and CartController
- `CartBinding` - Dedicated binding with `fenix: true` to preserve instance
- `Get.find<CartController>()` - Access controller from any page

### **Named Routing**
- `Get.toNamed(AppRoutes.cart)` - Navigate using route name
- `Get.arguments` - Pass data between pages
- Centralized route management in AppRoutes

### **Reactive UI with Obx()**
- Cart badge updates automatically
- Total price recalculates when items change
- Empty state updates dynamically

---

## 💡 Best Practices Implemented

✅ **Separation of Concerns**
- CartController handles logic only
- CartPage handles UI only
- CartItem model is data-only

✅ **Reactive Programming**
- Uses Rx types for automatic updates
- Obx() widgets react to state changes
- No manual listener management

✅ **Dependency Injection**
- Controllers initialized via Binding
- No manual instantiation in pages
- Get.find() retrieves from container

✅ **User Feedback**
- Snackbar notifications for actions
- Visual feedback with badge
- Empty state messaging

✅ **Code Reusability**
- CartItemCard is reusable component
- CartController is shared across pages
- Common styling and patterns

---

## 📊 State Flow Diagram

```
User Action → CartController Method → RxList Update
                                        ↓
                                    Obx() Listens
                                        ↓
                                   UI Re-renders
```

**Example: Adding to Cart**
```
ProductDetailPage: onPressed()
    ↓
cartController.addToCart(product)
    ↓
_cartItems.add(CartItem(...)) / increment quantity
    ↓
_cartItems.refresh()  (notify observers)
    ↓
ProductPage: Badge updates (Obx rebuilds)
CartPage: List updates (if already viewing)
```

---

## 🧪 Testing Scenarios

1. **Add Product to Cart**
   - Navigate to product detail
   - Click "Tambahkan ke Keranjang"
   - Verify: Badge shows 1, snackbar appears

2. **Multiple Same Products**
   - Add same product twice
   - Verify: Quantity increments, not duplicate items

3. **Update Quantity**
   - In CartPage: Click + to increase
   - Verify: Subtotal and total price update

4. **Remove Item**
   - Click delete on item
   - Verify: Item removed, badge updates

5. **Checkout**
   - Click "Checkout"
   - Verify: Success message, cart clears

6. **Empty Cart**
   - Click "Kosongkan"
   - Verify: Empty state displays

---

## 📝 Code Examples

### Adding Product to Cart

```dart
// From ProductDetailPage
ElevatedButton(
  onPressed: () => cartController.addToCart(product),
  child: const Text('Tambahkan ke Keranjang'),
)
```

### Cart Badge

```dart
// From ProductPage AppBar
Obx(() => 
  cartController.cartItemCount > 0
    ? Badge(count: cartController.cartItemCount)
    : SizedBox.shrink()
)
```

### Cart Item Controls

```dart
// From CartItemCard
IconButton(
  onPressed: () => cartController.decreaseQuantity(cartItem.product.id),
  icon: Icon(Icons.remove),
)
```

---

## 🎓 Learning Outcomes

This implementation teaches:

1. **Advanced State Management** - RxList and reactive updates
2. **Dependency Injection** - Bindings and Get.lazyPut
3. **Reactive UI Patterns** - Obx() for conditional rendering
4. **CRUD Operations** - Create, Read, Update, Delete patterns
5. **Component Design** - Reusable widgets with callbacks
6. **Error Handling** - Graceful fallbacks and notifications
7. **User Experience** - Feedback and empty states

---

## 🔗 File Locations

| Component | File |
|-----------|------|
| CartItem Model | `lib/model/cart_item.dart` |
| CartController | `lib/controller/cart_controller.dart` |
| CartPage | `lib/view/pages/cart_page.dart` |
| CartItemCard | `lib/view/widgets/cart_item_card.dart` |
| ProductDetailPage (updated) | `lib/view/pages/product_detail_page.dart` |
| ProductPage (updated) | `lib/view/pages/product_page.dart` |
| AppRoutes (updated) | `lib/routes/app_routes.dart` |
| AppPages (updated) | `lib/routes/app_pages.dart` |

---

## 🎉 Feature Complete!

All requirements from V. Tugas Praktikum have been implemented with best practices and full GetX integration.

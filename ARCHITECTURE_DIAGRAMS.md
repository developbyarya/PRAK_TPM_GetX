# 🎯 Shopping Cart Feature - Visual Architecture Guide

## System Architecture Diagram

```
┌─────────────────────────────────────────────────────────────────────┐
│                        GETX APPLICATION                              │
└─────────────────────────────────────────────────────────────────────┘
                                    │
                    ┌───────────────┼───────────────┐
                    │               │               │
                ┌───▼───┐      ┌───▼────┐     ┌───▼────┐
                │ Model │      │Service │     │Routes  │
                └───┬───┘      └───┬────┘     └───┬────┘
                    │              │              │
              ┌─────┴──────┐       │         ┌────┴─────┐
              │             │      │         │           │
         ┌────▼────┐   ┌────▼──┐  │    ┌────▼──┐  ┌───▼─────┐
         │ Product │   │CartItem│  │    │Routes │  │ AppPages│
         └─────────┘   └────────┘  │    └───────┘  └─────────┘
                                    │
                          ┌─────────▼──────────┐
                          │  ProductService   │
                          │  (HTTP/API)       │
                          └───────────────────┘
                                    │
                    ┌───────────────┼────────────────┐
                    │               │                │
              ┌─────▼─────┐   ┌─────▼──────┐   ┌────▼────┐
              │Controller │   │Controller  │   │Binding  │
              │ Product   │   │Cart        │   │         │
              └───────────┘   └────────────┘   └─────────┘
                                    │
                    ┌───────────────┼────────────────┐
                    │               │                │
              ┌─────▼──────┐  ┌─────▼───────┐ ┌────▼──────┐
              │ ProductPage│  │CartPage     │ │ProductDtl │
              │ - Badge    │  │ - Items     │ │- Add Button
              │ - Grid     │  │ - Total     │ │           │
              └────────────┘  └─────────────┘ └───────────┘
```

---

## Data Flow Diagram

### Adding Product to Cart

```
┌─────────────────────┐
│ ProductDetailPage   │
│                     │
│ + "Tambahkan ke     │
│   Keranjang" button │
└──────────┬──────────┘
           │ onPressed()
           │
           ▼
┌─────────────────────┐
│ CartController      │
│ addToCart(Product)  │
└──────────┬──────────┘
           │
           ├─ Check if product exists
           │
           ├─ YES: Increase quantity
           │       _cartItems[i] = CartItem(qty+1)
           │
           └─ NO: Add new item
                  _cartItems.add(CartItem(qty=1))
                  
           ▼
┌─────────────────────────────┐
│ _cartItems.refresh()        │
│ (Notify all observers)      │
└──────────┬──────────────────┘
           │
       ┌───┴────────────────────┐
       │                        │
       ▼                        ▼
┌─────────────────┐  ┌──────────────────┐
│ ProductPage     │  │ CartPage         │
│ Badge updates   │  │ (if opened)      │
│ via Obx()       │  │ List updates     │
└─────────────────┘  └──────────────────┘
       │
       ▼
┌─────────────────────────┐
│ UI Re-renders          │
│ Badge: "1", "2", etc. │
└─────────────────────────┘
```

---

## State Management Flow

```
                    ┌──────────────────────┐
                    │   CartController     │
                    │                      │
                    │  RxList<CartItem>    │
                    │  _cartItems = [].obs │
                    └──────────┬───────────┘
                               │
                ┌──────────────┼──────────────┐
                │              │              │
                ▼              ▼              ▼
         ┌─────────────┐ ┌──────────┐ ┌────────────┐
         │ ProductPage │ │CartPage  │ │ProductDtl  │
         │             │ │          │ │            │
         │ Obx(() =>   │ │Obx(() => │ │Uses        │
         │   Badge)    │ │  List)   │ │controller  │
         │             │ │          │ │            │
         └─────────────┘ └──────────┘ └────────────┘
                │              │              │
                └──────────────┼──────────────┘
                               │
                    ┌──────────▼───────────┐
                    │                      │
                    │  _cartItems changes  │
                    │  (via .refresh())    │
                    │                      │
                    └──────────┬───────────┘
                               │
                               ▼
                    ┌──────────────────────┐
                    │  All Obx() widgets   │
                    │  rebuild             │
                    │  automatically       │
                    └──────────────────────┘
```

---

## Dependency Injection Flow

```
┌──────────────────────────────────────────────────────────┐
│                   Application Start                       │
└────────────────────┬─────────────────────────────────────┘
                     │
                     ▼
          ┌──────────────────────┐
          │ ProductBinding       │
          │ (Initial Route)      │
          └────────┬─────────────┘
                   │
         ┌─────────┴──────────┐
         │                    │
         ▼                    ▼
    ┌─────────────┐     ┌──────────────┐
    │ProductCtlr  │     │CartCtlr      │
    │initialized  │     │initialized   │
    │lazy         │     │lazy          │
    └─────────────┘     └──────────────┘
         │                    │
         └─────────┬──────────┘
                   │
         ┌─────────▼──────────┐
         │ GetX Service       │
         │ Locator (Find)     │
         └────────────────────┘
                   │
         ┌─────────▼──────────────────────┐
         │ Any page can now access:       │
         │ Get.find<CartController>()     │
         │ Get.find<ProductController>() │
         └────────────────────────────────┘
```

---

## Navigation Flow Diagram

```
START
  │
  ├─→ GetMaterialApp
  │   initialRoute: '/products'
  │   getPages: AppPages.routes
  │
  └─→ ProductPage (/products)
      │   Badge: Count of items
      │   Get.toNamed(AppRoutes.cart)
      │
      ├─→ Tap Product Card
      │   Get.toNamed(
      │     AppRoutes.detail,
      │     arguments: product
      │   )
      │   │
      │   └─→ ProductDetailPage (/detail)
      │       │
      │       ├─→ "Tambahkan ke Keranjang"
      │       │   CartController.addToCart()
      │       │
      │       └─→ Get.back()
      │           Returns to ProductPage
      │           Badge updated
      │
      └─→ Tap Cart Badge
          Get.toNamed(AppRoutes.cart)
          │
          └─→ CartPage (/cart)
              │
              ├─→ View Items
              ├─→ +/- Quantity
              ├─→ Delete Items
              │
              └─→ Checkout or Continue
                  └─→ Get.back()
                      Returns to ProductPage
```

---

## Component Interaction Diagram

```
                    ┌────────────────┐
                    │  CartController│
                    │   (RxList)     │
                    └────────┬───────┘
                             │
            ┌────────────────┼────────────────┐
            │                │                │
            ▼                ▼                ▼
      ┌──────────┐    ┌────────────┐  ┌────────────┐
      │ProductPage   │CartPage    │  │ProductDtl  │
      │             │            │  │            │
      │ ┌────────┐  │ ┌────────┐ │  │ ┌────────┐ │
      │ │ Badge  │  │ │Items   │ │  │ │Button  │ │
      │ └────┬───┘  │ │List    │ │  │ └───┬────┘ │
      │      │      │ └───┬────┘ │  │     │      │
      │      │      │     │      │  │     │      │
      │   Obx()    Obx()  │     Obx()   onTap()  │
      │      │      │     │      │  │     │      │
      └──────┼──────┼─────┼──────┼──┼─────┼──────┘
             │      │     │      │  │     │
             └──────┼─────┼──────┼──┼─────┘
                    │     │      │  │
                    └─────┼──────┼──┘
                          │      │
                ┌─────────▼──────▼───────┐
                │ addToCart()            │
                │ removeFromCart()       │
                │ increaseQuantity()     │
                │ decreaseQuantity()     │
                │ clearCart()            │
                │ totalPrice getter      │
                │ cartItemCount getter   │
                └────────────────────────┘
```

---

## File Dependency Graph

```
main.dart
    │
    └──→ GetMaterialApp
         │
         ├──→ AppRoutes
         │    ├──→ '/products'
         │    ├──→ '/detail'
         │    └──→ '/cart'
         │
         └──→ AppPages
              │
              ├──→ ProductBinding
              │    ├──→ ProductController
              │    │    └──→ ProductService
              │    │         └──→ Product (Model)
              │    │
              │    └──→ CartController
              │         └──→ CartItem (Model)
              │
              ├──→ ProductPage
              │    ├──→ ProductController (Get.find)
              │    ├──→ CartController (Get.find)
              │    └──→ ProductCard (Widget)
              │
              ├──→ ProductDetailPage
              │    ├──→ Product (Model)
              │    └──→ CartController (Get.find)
              │
              └──→ CartPage
                   ├──→ CartController (Get.find)
                   ├──→ CartItemCard (Widget)
                   └──→ CartItem (Model)
```

---

## Reactive Update Cycle

```
User Action
    │
    ├─ Tap "Tambahkan ke Keranjang"
    │
    ▼
CartController.addToCart(product)
    │
    ├─ Update _cartItems
    │ └─ _cartItems.add() or increment quantity
    │
    ├─ Call _cartItems.refresh()
    │
    ▼
GetX Framework
    │
    ├─ Detect Rx variable change
    │
    ├─ Find all Obx() listeners
    │
    ▼
Update All Listeners
    │
    ├─ ProductPage Badge → Rebuilds
    │  (_cartItemCount changes)
    │
    ├─ CartPage List → Rebuilds
    │  (_cartItems changes)
    │
    └─ ProductDetailPage
       (if shown) → No rebuild needed
    
    ▼
UI Re-renders
    │
    ├─ Badge shows new count
    ├─ Cart list updates
    ├─ Total price recalculates
    │
    ▼
User sees updated UI
```

---

## Class Hierarchy

```
GetxController (from GetX)
    │
    ├──→ ProductController
    │    │
    │    ├─ final ProductService _productService
    │    ├─ final RxList<Product> _products
    │    ├─ final RxBool _isLoading
    │    │
    │    ├─ getter products
    │    ├─ getter isLoading
    │    │
    │    ├─ onInit()
    │    └─ _retrieveData()
    │
    └──→ CartController
         │
         ├─ final RxList<CartItem> _cartItems
         │
         ├─ getter cartItems
         ├─ getter cartItemCount
         ├─ getter totalPrice
         │
         ├─ addToCart(Product)
         ├─ removeFromCart(int)
         ├─ increaseQuantity(int)
         ├─ decreaseQuantity(int)
         ├─ clearCart()
         ├─ isProductInCart(int)
         └─ _cartItems.refresh()
```

---

## UI Widget Tree

```
GetMaterialApp
    │
    ├─→ ProductPage
    │   │
    │   └─→ Scaffold
    │       │
    │       ├─→ AppBar
    │       │   │
    │       │   └─→ Stack
    │       │       ├─→ IconButton (cart icon)
    │       │       └─→ Obx()
    │       │           └─→ Badge (count)
    │       │
    │       └─→ Obx()
    │           └─→ GridView
    │               └─→ ProductCard × N
    │
    ├─→ ProductDetailPage
    │   │
    │   └─→ Scaffold
    │       │
    │       ├─→ AppBar
    │       │
    │       └─→ SingleChildScrollView
    │           └─→ Column
    │               ├─→ Image carousel
    │               ├─→ Title, price, rating
    │               ├─→ Description
    │               ├─→ Tags
    │               ├─→ Reviews
    │               └─→ ElevatedButton
    │                   "Tambahkan ke Keranjang"
    │
    └─→ CartPage
        │
        └─→ Scaffold
            │
            ├─→ AppBar
            │
            └─→ Obx()
                │
                ├─→ Empty State (when empty)
                │   ├─→ Icon
                │   ├─→ Message
                │   └─→ Button
                │
                └─→ Column (when has items)
                    ├─→ Expanded
                    │   └─→ ListView
                    │       └─→ CartItemCard × N
                    │           ├─→ Image
                    │           ├─→ Info
                    │           ├─→ +/- buttons
                    │           └─→ Delete button
                    │
                    └─→ Bottom Section
                        ├─→ Total Price
                        └─→ Action Buttons
                            ├─→ Kosongkan
                            └─→ Checkout
```

---

## Data Model Relationships

```
┌─────────────┐
│   Product   │
├─────────────┤
│ - id        │
│ - title     │
│ - price     │
│ - images[]  │
│ - rating    │
│ - stock     │
│ - ...       │
└────────┬────┘
         │
         │ has 1..many
         │
         ▼
┌─────────────┐
│  CartItem   │
├─────────────┤
│ - product   │ (reference to Product)
│ - quantity  │ (user specified)
└─────────────┘
         │
         │ stored in
         │
         ▼
┌──────────────────┐
│ CartController   │
├──────────────────┤
│ RxList<CartItem> │
│ _cartItems[]     │
└──────────────────┘
```

---

## API Call to UI Update Sequence

```
① User opens ProductPage
    │
    ├─→ ProductBinding injected
    │   └─→ ProductController created
    │       └─→ onInit() called
    │
    ▼
② ProductController._retrieveData()
    │
    ├─→ ProductService.fetchProducts()
    │   │
    │   ├─→ HTTP GET to dummyjson.com/products
    │   │
    │   ├─→ Response received
    │   │
    │   └─→ JSON parsed
    │       └─→ Product.fromJson()
    │
    ▼
③ _products.assignAll(data)
    │
    ├─→ RxList notifies observers
    │
    ▼
④ Obx() in ProductPage detects change
    │
    ├─→ GridView rebuilds
    │
    └─→ ProductCard × N displayed
```

---

## Summary

This visual architecture demonstrates:
- ✅ Clean separation of concerns
- ✅ Reactive state management flow
- ✅ Dependency injection pattern
- ✅ Navigation structure
- ✅ Component relationships
- ✅ Data flow patterns
- ✅ UI update cycles

All components work together seamlessly using GetX principles! 🎉

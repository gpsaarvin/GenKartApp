import 'package:flutter/foundation.dart';
import 'package:genkart/core/models/cart_item.dart';
import 'package:genkart/core/models/product.dart';

class CartService extends ChangeNotifier {
  static final CartService _instance = CartService._internal();
  factory CartService() => _instance;
  CartService._internal();

  final List<CartItem> _items = [];

  List<CartItem> get items => List.unmodifiable(_items);

  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);

  double get totalAmount =>
      _items.fold(0.0, (sum, item) => sum + item.totalPrice);

  bool get isEmpty => _items.isEmpty;

  bool get isNotEmpty => _items.isNotEmpty;

  void addToCart({
    required Product product,
    required int quantity,
    String? selectedSize,
    String? selectedColor,
  }) {
    final cartItemId =
        '${product.id}_${selectedSize ?? 'default'}_${selectedColor ?? 'default'}';

    // Check if item already exists in cart
    final existingItemIndex =
        _items.indexWhere((item) => item.id == cartItemId);

    if (existingItemIndex != -1) {
      // Update quantity if item exists
      final existingItem = _items[existingItemIndex];
      _items[existingItemIndex] = existingItem.copyWith(
        quantity: existingItem.quantity + quantity,
      );
    } else {
      // Add new item to cart
      final cartItem = CartItem(
        id: cartItemId,
        productId: product.id,
        name: product.name,
        imageUrl: product.imageUrl,
        price: product.price,
        quantity: quantity,
        selectedSize: selectedSize,
        selectedColor: selectedColor,
        category: product.category,
      );
      _items.add(cartItem);
    }

    notifyListeners();
  }

  void removeFromCart(String cartItemId) {
    _items.removeWhere((item) => item.id == cartItemId);
    notifyListeners();
  }

  void updateQuantity(String cartItemId, int newQuantity) {
    if (newQuantity <= 0) {
      removeFromCart(cartItemId);
      return;
    }

    final itemIndex = _items.indexWhere((item) => item.id == cartItemId);
    if (itemIndex != -1) {
      _items[itemIndex] = _items[itemIndex].copyWith(quantity: newQuantity);
      notifyListeners();
    }
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }

  CartItem? getItem(String cartItemId) {
    try {
      return _items.firstWhere((item) => item.id == cartItemId);
    } catch (e) {
      return null;
    }
  }

  bool isInCart(String productId) {
    return _items.any((item) => item.productId == productId);
  }

  int getProductQuantityInCart(String productId) {
    return _items
        .where((item) => item.productId == productId)
        .fold(0, (sum, item) => sum + item.quantity);
  }
}

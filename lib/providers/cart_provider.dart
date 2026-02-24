// lib/providers/cart_provider.dart
import 'package:flutter/material.dart';
import '../models/models.dart';

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];
  final Set<String> _favorites = {};

  List<CartItem> get items => List.unmodifiable(_items);
  Set<String> get favorites => Set.unmodifiable(_favorites);

  int get totalItems => _items.fold(0, (sum, item) => sum + item.quantity);
  double get totalPrice => _items.fold(0.0, (sum, item) => sum + item.total);
  bool get isEmpty => _items.isEmpty;

  bool isFavorite(String id) => _favorites.contains(id);

  void addItem(FoodItem food) {
    final idx = _items.indexWhere((i) => i.food.id == food.id);
    if (idx >= 0) {
      _items[idx].quantity++;
    } else {
      _items.add(CartItem(food: food));
    }
    notifyListeners();
  }

  void removeItem(String id) {
    _items.removeWhere((i) => i.food.id == id);
    notifyListeners();
  }

  void incrementQty(String id) {
    final idx = _items.indexWhere((i) => i.food.id == id);
    if (idx >= 0) {
      _items[idx].quantity++;
      notifyListeners();
    }
  }

  void decrementQty(String id) {
    final idx = _items.indexWhere((i) => i.food.id == id);
    if (idx >= 0) {
      if (_items[idx].quantity <= 1) {
        _items.removeAt(idx);
      } else {
        _items[idx].quantity--;
      }
      notifyListeners();
    }
  }

  void toggleFavorite(String id) {
    if (_favorites.contains(id)) {
      _favorites.remove(id);
    } else {
      _favorites.add(id);
    }
    notifyListeners();
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }

  int getQty(String id) {
    final idx = _items.indexWhere((i) => i.food.id == id);
    return idx >= 0 ? _items[idx].quantity : 0;
  }
}
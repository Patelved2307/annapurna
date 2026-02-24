// lib/theme/cart_provider.dart
//
// Re-exports the CartProvider that lives in providers/cart_provider.dart.
// main.dart imports from 'theme/cart_provider.dart' so we keep this shim
// to avoid breaking any other file that already imports the original path.

export '../providers/cart_provider.dart';
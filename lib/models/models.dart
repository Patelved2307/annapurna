// lib/models/models.dart

enum DietaryLabel {
  satvik,
  jain,
  vrat,
  prasad,
  nonog,
}

extension DietaryLabelExt on DietaryLabel {
  String get displayName {
    switch (this) {
      case DietaryLabel.satvik: return 'Satvik';
      case DietaryLabel.jain: return 'Jain';
      case DietaryLabel.vrat: return 'Vrat';
      case DietaryLabel.prasad: return 'Prasad';
      case DietaryLabel.nonog: return 'No Onion-Garlic';
    }
  }

  String get emoji {
    switch (this) {
      case DietaryLabel.satvik: return '🌿';
      case DietaryLabel.jain: return '🕉️';
      case DietaryLabel.vrat: return '🌙';
      case DietaryLabel.prasad: return '🛕';
      case DietaryLabel.nonog: return '🚫';
    }
  }
}

enum ATCTier { tier1, tier2, tier3, tier4 }

extension ATCTierExt on ATCTier {
  String get name {
    switch (this) {
      case ATCTier.tier1: return 'ATC Tier 1';
      case ATCTier.tier2: return 'ATC Tier 2';
      case ATCTier.tier3: return 'ATC Tier 3';
      case ATCTier.tier4: return 'ATC Tier 4';
    }
  }

  String get title {
    switch (this) {
      case ATCTier.tier1: return 'Pure Vegetarian Certified';
      case ATCTier.tier2: return 'Satvik / No Onion-Garlic';
      case ATCTier.tier3: return 'Temple Kitchen / Prasad';
      case ATCTier.tier4: return 'Jain Certified';
    }
  }

  String get emoji {
    switch (this) {
      case ATCTier.tier1: return '🌿';
      case ATCTier.tier2: return '🙏';
      case ATCTier.tier3: return '🛕';
      case ATCTier.tier4: return '🕉️';
    }
  }

  String get description {
    switch (this) {
      case ATCTier.tier1:
        return '100% veg-only kitchen. No non-veg ever enters. FSSAI certified with physical inspection & bi-annual re-inspection.';
      case ATCTier.tier2:
        return 'All Tier 1 requirements met. NONOG preparation with separate utensils. Chef trained in Satvik principles.';
      case ATCTier.tier3:
        return 'All Tier 1 & 2 met. Ritual purity protocols followed. Verified experience with deity-specific bhog traditions.';
      case ATCTier.tier4:
        return 'No root vegetables, strict Jain compliance. Paryushan protocols available. Community endorsement recommended.';
    }
  }
}

class FoodItem {
  final String id;
  final String name;
  final String nameSanskrit;
  final String kitchen;
  final double price;
  final String emoji;
  final List<DietaryLabel> labels;
  final double rating;
  final int totalOrders;
  final String description;
  final String? imagePath;
  final bool isAvailable;
  final ATCTier kitchenTier;

  const FoodItem({
    required this.id,
    required this.name,
    this.nameSanskrit = '',
    required this.kitchen,
    required this.price,
    required this.emoji,
    required this.labels,
    required this.rating,
    required this.totalOrders,
    this.description = '',
    this.imagePath,
    this.isAvailable = true,
    this.kitchenTier = ATCTier.tier1,
  });
}

class CartItem {
  final FoodItem food;
  int quantity;

  CartItem({required this.food, this.quantity = 1});

  double get total => food.price * quantity;
}

class Festival {
  final String name;
  final String emoji;
  final String dateStr;
  final String specialItems;
  final String description;
  final List<DietaryLabel> labels;

  const Festival({
    required this.name,
    required this.emoji,
    required this.dateStr,
    required this.specialItems,
    this.description = '',
    this.labels = const [],
  });
}

class PrasadItem {
  final String name;
  final String emoji;
  final String description;
  final double price;
  final String deity;

  const PrasadItem({
    required this.name,
    required this.emoji,
    required this.description,
    required this.price,
    this.deity = '',
  });
}

class Testimonial {
  final String text;
  final String name;
  final String city;
  final String avatar;

  const Testimonial({
    required this.text,
    required this.name,
    required this.city,
    required this.avatar,
  });
}
enum ListingCategory {
  nearby,
  popular;

  String get name {
    switch (this) {
      case ListingCategory.nearby:
        return 'nearby';
      case ListingCategory.popular:
        return 'popular';
    }
  }
}

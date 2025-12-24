# Common Widgets for Details Screens

This folder contains shared widgets that are used across different details screens in the application.

## Widgets

### 1. `DetailsTabIndicator`
A custom tab indicator decoration that creates a centered, fixed-width indicator bar.

**Usage:**
```dart
TabBar(
  indicator: DetailsTabIndicator(
    color: context.color.primary,
    width: 98,
  ),
  // ... other properties
)
```

**Properties:**
- `color`: The color of the indicator bar
- `width`: The width of the indicator bar in logical pixels

### 2. `DetailsTabBar`
A pre-styled tab bar with consistent theming and custom indicator.

**Usage:**
```dart
DetailsTabBar(
  controller: _tabController,
  tabs: const ['About', 'Gallery', 'Review'],
  indicatorWidth: 98, // optional, defaults to 98
)
```

**Properties:**
- `controller`: The TabController for managing tab state
- `tabs`: List of tab labels
- `indicatorWidth`: Width of the custom indicator (optional)

### 3. `DetailsScreenLayout`
A standardized layout structure for details screens with header, basic info, tabs, and optional bottom section.

**Usage:**
```dart
DetailsScreenLayout(
  header: YourHeaderWidget(),
  basicInfo: YourBasicInfoWidget(),
  tabBar: DetailsTabBar(...),
  tabViews: [
    YourTab1Widget(),
    YourTab2Widget(),
    YourTab3Widget(),
  ],
  bottomSection: YourBottomSectionWidget(), // optional
)
```

**Properties:**
- `header`: The main header widget (e.g., image carousel, title)
- `basicInfo`: Basic information section below header
- `tabBar`: The tab bar widget
- `tabViews`: List of tab content widgets
- `tabController`: The TabController for managing tab state
- `bottomSection`: Optional bottom section (e.g., booking section)

### 4. `DetailsBasicInfo`
A standardized basic info widget that displays category, rating, title, and address.

**Usage:**
```dart
DetailsBasicInfo(
  category: 'Parking',
  rating: 4.5,
  reviewCount: 123,
  title: 'Premium Parking Space',
  address: '123 Main St, City, State',
  showSendButton: true, // optional
  showPadding: true, // optional
)
```

**Properties:**
- `category`: The category/tag to display
- `rating`: The rating value
- `reviewCount`: Number of reviews
- `title`: The main title
- `address`: The location address
- `showSendButton`: Whether to show the send button (optional)
- `showPadding`: Whether to apply padding (optional)

### 5. `DetailsGalleryTab`
A standardized gallery tab that displays images in a grid layout.

**Usage:**
```dart
DetailsGalleryTab(
  images: ['url1', 'url2', 'url3'],
  
  useFileutlis: false, // optional, for processing image URLs
  
  useFileUtils: false, // optional, for processing image URLs
  
)
```

**Properties:**
- `images`: List of image URLs to display
  
- `useFileutlis`: Whether to process URLs through Fileutlis (optional)
  
- `useFileUtils`: Whether to process URLs through FileUtils (optional)
  

### 6. `DetailsHeader`
A standardized header widget with image carousel, back button, and action buttons.

**Usage:**
```dart
DetailsHeader(
  images: ['url1', 'url2', 'url3'],
  isFavorite: false,
  
  useFileutlis: false,
  
  useFileUtils: false,
  
  onFavoriteToggle: () {}, // optional
  onShare: () {}, // optional
)
```

**Properties:**
- `images`: List of image URLs for the carousel
- `isFavorite`: Whether the item is favored
  
- `useFileutlis`: Whether to process URLs through Fileutlis
  
- `useFileUtils`: Whether to process URLs through FileUtils
  
- `showFavoriteButton`: Whether to show the favorite button (optional, defaults to true)
- `onFavoriteToggle`: Callback for favorite toggle (optional)
- `onShare`: Callback for share action (optional)

### 7. `DetailsAboutTab`
A standardized about tab that displays description, facilities, working hours, and address with map.

**Usage:**
```dart
DetailsAboutTab(
  description: 'Detailed description...',
  facilities: [amenity1, amenity2],
  workingHours: '9:00 AM to 6:00 PM',
  address: '123 Main St, City, State',
  latitude: 40.7128,
  longitude: -74.0060,
  title: 'Item Title',
  
  useFileutlis: false, // optional
  
  useFileUtils: false, // optional
  
)
```

**Properties:**
- `description`: The item description
- `facilities`: List of available amenities
- `workingHours`: Available working hours
- `address`: The location address
- `latitude`: Location latitude for map
- `longitude`: Location longitude for map
- `title`: The item title for map marker
  
- `useFileutlis`: Whether to process URLs through Fileutlis (optional)
  
- `useFileUtils`: Whether to process URLs through FileUtils (optional)
  

## Benefits

1. **Consistency**: Ensures all details screens have the same look and feel
2. **Maintainability**: Changes to common elements only need to be made in one place
3. **Reusability**: Easy to create new details screens with the same structure
4. **Code Reduction**: Eliminates duplicate code across screens
5. **Standardization**: Enforces consistent UI patterns

## Current Usage

These widgets are currently used in:
- `ParkingDetailsScreen` - For parking space details
- `ListingDetailsScreen` - For listing details

## Adding New Details Screens

To create a new details screen:

1. Import the common widgets:
   ```dart
  
   import 'package:music_near_me/app/presentation/shared/widget/index.dart';
  
   presentation/shared/widget/index.dart';
  
   ```

2. Use the `DetailsScreenLayout` structure:
   ```dart
   return DetailsScreenLayout(
     header: YourHeaderWidget(),
     basicInfo: YourBasicInfoWidget(),
     tabBar: DetailsTabBar(
       controller: _tabController,
       tabs: const ['Tab1', 'Tab2', 'Tab3'],
     ),
     tabViews: [
       YourTab1Widget(),
       YourTab2Widget(),
       YourTab3Widget(),
     ],
     tabController: _tabController,
   );
   ```

3. Ensure your screen has a `TabController` for the tabs to work properly.

# Expense Tracker

A complete Flutter expense tracking application with local persistence, beautiful charts, and Material 3 design.

> **On the phone the app is branded Amwaly (أموالي)** with an Arabic interface, bills, installments and backup/restore screens.

## Screenshots

| المعاملات (Transactions) | لوحة الحساب (Dashboard) | الفواتير (Bills) | الإعدادات (Settings) |
|---|---|---|---|
| ![Transactions](https://protoflio-khaki.vercel.app/uploads/images/1788302206002-20cqd5.webp) | ![Dashboard](https://protoflio-khaki.vercel.app/uploads/images/1788302206884-0yi79g.webp) | ![Bills](https://protoflio-khaki.vercel.app/uploads/images/1788302206222-6mgde8.webp) | ![Settings](https://protoflio-khaki.vercel.app/uploads/images/1788302206665-2frixh.webp) |

## Build status

No prebuilt APK or release artifact is published for this repository. The app builds from source with the Flutter SDK (`flutter build apk --release`); the `android/`, `ios/`, `web/`, `windows/`, `linux/` and `macos/` targets are all present.

## Features

✅ **Transaction Management**
- Add income and expense transactions
- Categorize transactions (Food, Transport, Bills, Entertainment, Others)
- Delete transactions with swipe gesture
- View all transactions in a clean, organized list

✅ **Smart Filtering**
- Filter by All, Today, This Month, This Year
- Real-time filtering with instant results

✅ **Financial Analytics**
- **Pie Chart**: Visual breakdown of expenses by category
- **Bar Chart**: Last 7 days spending trend
- Summary cards showing Income, Expenses, and Balance

✅ **Data Persistence**
- Hive local database for offline storage
- Sample dummy data included for demonstration
- Data persists after app restart

✅ **Modern UI**
- Material 3 design system
- Light and Dark theme support
- Responsive layouts
- Smooth animations and transitions
- Empty states with helpful messages

## Tech Stack

- **Flutter**: Latest stable version
- **State Management**: Provider
- **Local Storage**: Hive + Hive Flutter
- **Charts**: fl_chart
- **Code Generation**: build_runner + hive_generator

## Project Structure

```
lib/
├── models/
│   └── transaction.dart          # Transaction model with Hive annotations
├── providers/
│   └── transaction_provider.dart # State management and business logic
├── screens/
│   ├── home_screen.dart          # Main screen with transactions list
│   ├── add_transaction_screen.dart # Form to add new transactions
│   └── statistics_screen.dart    # Analytics with charts
├── widgets/
│   ├── transaction_card.dart     # Reusable transaction card
│   ├── summary_card.dart         # Financial summary cards
│   ├── filter_chips.dart         # Time period filter chips
│   ├── category_pie_chart.dart   # Pie chart for categories
│   └── spending_bar_chart.dart   # Bar chart for 7-day spending
└── main.dart                      # App entry point
```

## Setup Instructions

### Prerequisites
- Flutter SDK (3.0.0 or higher)
- Dart SDK (3.0.0 or higher)
- Android Studio / VS Code with Flutter extensions

### Installation Steps

1. **Clone or navigate to the project directory**
   ```bash
   cd "c:\DEV\Expense Tracker"
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Generate Hive adapters** (IMPORTANT)
   ```bash
   flutter pub run build_runner build
   ```
   
   This command generates the `transaction.g.dart` file required for Hive to serialize/deserialize the Transaction model.

4. **Run the app**
   ```bash
   flutter run
   ```

### Troubleshooting

**If you see "TransactionAdapter not found" error:**
- Make sure you ran `flutter pub run build_runner build`
- Check that `transaction.g.dart` was generated in `lib/models/`
- Try running `flutter pub run build_runner build --delete-conflicting-outputs` if there are conflicts

**If charts are not displaying:**
- Ensure you have internet connection for the first run
- The app creates sample data automatically on first launch

## Usage Guide

### Adding Transactions
1. Tap the **"+ Add Transaction"** floating button
2. Select **Income** or **Expense**
3. Enter title, amount, category, and date
4. Tap **Save Transaction**

### Filtering Transactions
- Use the filter chips at the top: **All**, **Today**, **Month**, **Year**
- Transactions update instantly

### Viewing Statistics
1. Tap the **Statistics** tab in bottom navigation
2. View pie chart for category breakdown
3. Scroll down to see 7-day spending trend

### Deleting Transactions
- **Swipe left** on any transaction card in the Home tab
- Transaction is deleted immediately

## Code Generation

This project uses Hive code generation. Whenever you modify the `Transaction` model:

```bash
# Generate once
flutter pub run build_runner build

# Or watch for changes (recommended during development)
flutter pub run build_runner watch
```

## Dependencies

```yaml
dependencies:
  provider: ^6.1.1           # State management
  hive: ^2.2.3               # NoSQL database
  hive_flutter: ^1.1.0       # Hive Flutter integration
  fl_chart: ^0.66.0          # Charts library
  intl: ^0.19.0              # Date formatting

dev_dependencies:
  hive_generator: ^2.0.1     # Code generation for Hive
  build_runner: ^2.4.7       # Runs code generators
```

## Architecture

The app follows **Clean Architecture** principles:

- **Models**: Data structures with Hive annotations
- **Providers**: Business logic and state management
- **Screens**: Full-page views with routing
- **Widgets**: Reusable UI components

## Sample Data

The app includes 10 sample transactions on first launch covering:
- Income: Salary, Freelance projects
- Expenses: Food, Transport, Bills, Entertainment

## License

This is a demonstration project for educational purposes.

## Support

For issues or questions about this Flutter Expense Tracker:
1. Check the setup instructions above
2. Ensure all dependencies are installed
3. Verify Hive adapters are generated
4. Run `flutter clean` and `flutter pub get` if issues persist

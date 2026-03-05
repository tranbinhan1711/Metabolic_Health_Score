# Quick Start Guide - Metabolic Health Score App

## Bước 1: Cài đặt Dependencies

Mở terminal trong thư mục project và chạy:

```bash
flutter pub get
```

## Bước 2: Kiểm tra thiết bị

Kiểm tra các thiết bị có sẵn:

```bash
flutter devices
```

## Bước 3: Chạy App

### Chạy trên iOS Simulator (macOS):
```bash
flutter run -d "iPhone 15 Pro"
```

### Chạy trên Android Emulator:
```bash
flutter run -d emulator-5554
```

### Chạy trên Chrome (Web):
```bash
flutter run -d chrome
```

## Bước 4: Hot Reload

Khi app đang chạy:
- Nhấn `r` để reload
- Nhấn `R` để restart
- Nhấn `q` để quit

## Troubleshooting

### Lỗi: "Unable to locate Android SDK"
```bash
flutter doctor
flutter doctor --android-licenses
```

### Lỗi: "CocoaPods not installed" (iOS)
```bash
sudo gem install cocoapods
cd ios
pod install
```

### Lỗi: Dependencies không tìm thấy
```bash
flutter clean
flutter pub get
flutter run
```

## Build Production

### Android APK:
```bash
flutter build apk --release
# File sẽ ở: build/app/outputs/flutter-apk/app-release.apk
```

### iOS (cần macOS):
```bash
flutter build ios --release
# Sau đó mở Xcode để archive và upload
```

## Cấu trúc Màn hình

1. **Onboarding** (4 màn) - Giới thiệu app
2. **Questionnaire** (5 màn) - Thu thập thông tin user
3. **Home/Dashboard** - Màn hình chính với Daily Calorie chart
4. **Statistics** - Các biểu đồ thống kê
5. **Profile** - Thông tin cá nhân
6. **Premium** - Unlock features

## Features Chính

✅ Dark theme với neon green accent
✅ Circular progress chart với gradient
✅ Line charts & Bar charts
✅ Smooth animations
✅ Custom widgets
✅ State management với Provider

Enjoy coding! 🚀

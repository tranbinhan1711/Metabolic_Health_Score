# Metabolic Health Score App

Ứng dụng theo dõi sức khỏe trao đổi chất với giao diện đẹp mắt, hiện đại sử dụng Flutter.

## Tính năng

### 🎯 Core Features
- ✅ **Onboarding Flow** - Màn hình giới thiệu ứng dụng (4 màn)
- ✅ **Questionnaire** - Thu thập thông tin người dùng (5 màn: giới tính, tuổi, cân nặng, chiều cao, mục tiêu)
- ✅ **Dashboard** - Màn hình chính với biểu đồ tròn Daily Calorie
- ✅ **Statistics** - Thống kê với các biểu đồ (line charts, bar charts)
- ✅ **Profile** - Trang cá nhân với các cài đặt
- ✅ **Premium/Unlock** - Màn hình mua gói Premium

### 📱 Detail Screens (Mới)
- ✅ **Sleep Tracking Detail** - Chi tiết giấc ngủ với Deep/Light/REM sleep, sleep schedule
- ✅ **Weight Tracking** - Theo dõi cân nặng với biểu đồ, BMI, progress tracker
- ✅ **AI Health Assistant** - Chat với AI để nhận tư vấn sức khỏe
- ✅ **Wearables Connection** - Kết nối thiết bị đeo (Apple Watch, Fitbit, Garmin, Oura Ring, etc.)
- ✅ **Food/Meal Logging** - Ghi nhận bữa ăn với calorie tracking, barcode scanner
- ✅ **Workout Tracking** - Theo dõi tập luyện với quick start, workout history

### 📊 Metrics Tracking
- Daily Calorie intake (với biểu đồ tròn gradient)
- Weight progress tracking với BMI
- Sleep quality monitoring (Deep, Light, REM, Awake)
- Water intake
- Steps counter
- Macros breakdown (Protein, Carbs, Fat)
- Workout calories burned
- Heart rate tracking

### 🎨 Design Features
- Dark theme với màu xanh neon (#00FF87)
- Gradient backgrounds và cards
- Smooth animations và page transitions
- Custom charts với fl_chart
- Modern iOS-style UI
- Glow effects và shadows
- Interactive cards với tap navigation

## Tech Stack

- **Framework**: Flutter 3.0+
- **State Management**: Provider
- **Charts**: fl_chart ^0.65.0
- **UI Components**: Custom widgets
- **Theme**: Dark theme với gradient effects

## Cấu trúc Project

```
lib/
├── main.dart                          # Entry point
├── providers/
│   └── app_state.dart                 # State management
├── theme/
│   └── app_theme.dart                 # Colors, gradients, text styles
├── screens/
│   ├── onboarding/
│   │   └── onboarding_screen.dart     # Onboarding flow (4 pages)
│   ├── questionnaire/
│   │   ├── questionnaire_flow.dart    # Questionnaire coordinator
│   │   ├── gender_question_screen.dart
│   │   ├── age_question_screen.dart
│   │   ├── weight_question_screen.dart
│   │   ├── height_question_screen.dart
│   │   └── target_weight_screen.dart
│   ├── main/
│   │   └── main_tab_screen.dart       # Bottom navigation
│   ├── home/
│   │   └── home_screen.dart           # Dashboard với calorie circle
│   ├── statistics/
│   │   └── statistics_screen.dart     # Charts và statistics
│   ├── profile/
│   │   └── profile_screen.dart        # User profile
│   ├── premium/
│   │   └── premium_screen.dart        # Premium features
│   ├── sleep/
│   │   └── sleep_detail_screen.dart   # Sleep tracking detail
│   ├── weight/
│   │   └── weight_tracking_screen.dart # Weight tracking
│   ├── ai/
│   │   └── ai_messages_screen.dart    # AI chat assistant
│   ├── devices/
│   │   └── wearables_connection_screen.dart # Device connections
│   ├── food/
│   │   └── meal_logging_screen.dart   # Food diary
│   └── workout/
│       └── workout_tracking_screen.dart # Workout tracking
└── widgets/
    ├── gradient_button.dart           # Custom gradient button
    └── metric_card.dart               # Metric display card
```

## Cài đặt

### Prerequisites
- Flutter SDK (3.0.0 trở lên)
- Dart SDK
- iOS Simulator / Android Emulator hoặc thiết bị thật

### Bước 1: Clone project
```bash
cd Metabolic_Health_Score
```

### Bước 2: Cài đặt dependencies
```bash
flutter pub get
```

### Bước 3: Chạy app
```bash
# iOS
flutter run

# Android
flutter run

# Hoặc chọn device cụ thể
flutter run -d <device_id>
```

## Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.2
  fl_chart: ^0.65.0              # Charts library
  provider: ^6.1.1               # State management
  shared_preferences: ^2.2.2     # Local storage
  smooth_page_indicator: ^1.1.0  # Page indicators
```

## Màn hình

### 1. Onboarding (4 màn)
- Welcome screen với animated icon
- Sleep monitoring intro
- Nutrition tracking intro  
- Progress visualization intro

### 2. Questionnaire (5 màn)
- Gender selection (Male/Female/Other)
- Age input (với slider tương tác)
- Weight input (kg/lbs)
- Height input (cm/ft)
- Target weight với comparison

### 3. Home/Dashboard
- Daily Calorie circular chart với gradient xanh neon
- Today's metrics cards (Calories, Steps, Sleep, Weight)
- Health Score card với rating
- Quick actions (Log Meal, Workout)
- AI Chat button

### 4. Statistics
- Period selector (Week/Month/Year)
- Weight progress line chart
- Calorie intake bar chart
- Sleep quality line chart
- Weekly summary với total stats

### 5. Profile
- User information với avatar
- Stats cards (Weight, Height, Age)
- Settings menu
- Connected Devices link
- Premium unlock button

### 6. Premium
- Feature list với icons
- Pricing options (Monthly/Yearly)
- Free trial offer
- Advanced analytics, meal planning, workout programs

### 7. Sleep Detail ⭐
- Last night sleep duration (hours + minutes)
- Sleep quality breakdown (Deep, Light, REM, Awake)
- Weekly sleep chart
- Sleep schedule với bedtime/wake up times
- Sleep score và recommendations

### 8. Weight Tracking ⭐
- Current weight với gradient card
- Progress tracker (start → current → goal)
- Weight history chart (1W/1M/3M/6M/1Y)
- BMI calculator và rating
- Weight loss/gain insights

### 9. AI Health Assistant ⭐
- Chat interface với AI bot
- Quick reply suggestions
- Health advice và recommendations
- Personalized tips based on data
- Chat history

### 10. Wearables Connection ⭐
- Connected devices list (Apple Watch, Fitbit, Garmin, Oura, Withings)
- Health apps integration (Apple Health, Google Fit, Strava, MyFitnessPal)
- Sync status và last synced time
- Connect/disconnect toggles

### 11. Food/Meal Logging ⭐
- Date selector để xem các ngày khác
- Calories summary với progress bar
- Macros breakdown (Protein, Carbs, Fat)
- Breakfast/Lunch/Snacks/Dinner sections
- Individual food items với calories
- Barcode scanner
- Photo capture
- Add meal buttons

### 12. Workout Tracking ⭐
- Today's activity summary (calories, duration, heart rate)
- Quick start workout cards (Running, Cycling, Swimming, Yoga, Strength)
- Recent workout history
- Weekly activity chart
- Workout stats (total workouts, hours, calories)
- Start new workout button

## Theme Colors

```dart
Primary Green: #00FF87 (Neon Green)
Dark Green: #0A4A2E
Background: #0D1B12
Card Background: #1A2F23
Dark Navy: #1A1F3A
```

## Customization

### Thay đổi màu chính
Sửa file `lib/theme/app_theme.dart`:
```dart
static const Color primaryGreen = Color(0xFF00FF87);
```

### Thêm metrics mới
1. Cập nhật `HealthData` trong `app_state.dart`
2. Thêm `MetricCard` mới trong `home_screen.dart`
3. Tạo chart tương ứng trong `statistics_screen.dart`

## Build Production

### iOS
```bash
flutter build ios --release
```

### Android
```bash
flutter build apk --release
# hoặc
flutter build appbundle --release
```

## Roadmap

- [ ] Integration với Apple Health / Google Fit
- [ ] Backend API integration
- [ ] Push notifications
- [ ] Social features (chia sẻ tiến độ)
- [ ] AI-powered recommendations
- [ ] Meal scanner với ML
- [ ] Workout video tutorials

## License

MIT License - Bạn tự do sử dụng cho mục đích cá nhân và thương mại.

## Support

Nếu có vấn đề hoặc câu hỏi, hãy tạo issue trên GitHub repo.

---

Made with ❤️ using Flutter

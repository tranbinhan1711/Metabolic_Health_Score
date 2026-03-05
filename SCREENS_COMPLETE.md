# Danh sách Đầy Đủ Các Màn Hình - Metabolic Health Score App

## 📱 Tổng quan: 18 Màn hình hoàn chỉnh

### 🎬 ONBOARDING & SETUP (9 màn)

#### 1-4. Onboarding Flow (4 màn)
- **Screen 1**: Welcome to Metabolic Health Score
- **Screen 2**: Monitor Your Sleep Quality
- **Screen 3**: Track Your Daily Nutrition  
- **Screen 4**: Visualize Your Progress

#### 5-9. Questionnaire (5 màn)
- **Screen 5**: Gender Selection (Male/Female/Other)
- **Screen 6**: Age Input (slider 15-80)
- **Screen 7**: Weight Input (kg/lbs)
- **Screen 8**: Height Input (cm/ft)
- **Screen 9**: Target Weight (với comparison)

---

### 🏠 MAIN APP (3 màn trong Bottom Navigation)

#### 10. Home/Dashboard
- **Path**: `lib/screens/home/home_screen.dart`
- **Features**:
  - Daily Calorie circular chart với gradient
  - 4 Metric cards (Calories, Steps, Sleep, Weight) - clickable
  - Health Score card
  - Quick actions (Log Meal, Workout)
  - AI Chat button trong header
- **Navigation từ đây**:
  - Tap Calories → Meal Logging Screen
  - Tap Steps → Workout Tracking Screen
  - Tap Sleep → Sleep Detail Screen
  - Tap Weight → Weight Tracking Screen
  - Tap AI icon → AI Messages Screen
  - Tap Log Meal → Meal Logging Screen
  - Tap Workout → Workout Tracking Screen

#### 11. Statistics
- **Path**: `lib/screens/statistics/statistics_screen.dart`
- **Features**:
  - Period selector (Week/Month/Year)
  - Weight progress line chart
  - Calorie intake bar chart
  - Sleep quality line chart
  - Weekly summary card

#### 12. Profile
- **Path**: `lib/screens/profile/profile_screen.dart`
- **Features**:
  - User avatar và info
  - Stats cards (Weight, Height, Age)
  - Settings menu với các options:
    - Personal Information
    - Notifications
    - Health Goals
    - **Connected Devices** → Link to Wearables Screen
    - Activity History
    - **Unlock Premium** → Link to Premium Screen
  - Help & Support
  - Privacy Policy
  - Terms of Service
  - Logout button

---

### 📊 DETAIL SCREENS (6 màn chi tiết)

#### 13. Sleep Detail Screen ⭐
- **Path**: `lib/screens/sleep/sleep_detail_screen.dart`
- **Features**:
  - Last night sleep: 7h 32min (large display)
  - Bedtime & Wake up time
  - Sleep quality cards:
    - Deep Sleep: 2h 15m (30%)
    - Light Sleep: 4h 20m (58%)
    - REM Sleep: 57m (12%)
    - Awake: 12m (2%)
  - Weekly sleep bar chart
  - Sleep schedule (Weekdays/Weekends) với toggle
- **Colors**: Purple gradient theme

#### 14. Weight Tracking Screen ⭐
- **Path**: `lib/screens/weight/weight_tracking_screen.dart`
- **Features**:
  - Current weight: 68.5 kg (large card)
  - Start/Goal/Left stats
  - Progress bar (42% completed, 2.5 kg lost)
  - Weight history line chart (1W/1M/3M/6M/1Y selector)
  - BMI card: 23.7 (Normal)
  - Add weight button
- **Colors**: Green gradient theme

#### 15. AI Health Assistant ⭐
- **Path**: `lib/screens/ai/ai_messages_screen.dart`
- **Features**:
  - Chat interface với AI bot
  - Message bubbles (user & AI)
  - Quick reply chips:
    - 💪 Workout tips
    - 🥗 Meal ideas
    - 📊 Progress report
    - 😴 Sleep advice
  - Message input với send button
  - AI avatar với "Online" status
- **Colors**: Green accents cho user messages

#### 16. Wearables Connection Screen ⭐
- **Path**: `lib/screens/devices/wearables_connection_screen.dart`
- **Features**:
  - **Connected Devices**:
    - ✅ Apple Watch Series 8 (Connected, last synced)
  - **Available Devices**:
    - Fitbit Charge 6
    - Garmin Venu 3
    - Oura Ring Gen 3
    - Withings Scale
    - Samsung Galaxy Watch
  - **Health Apps**:
    - ✅ Apple Health (Connected)
    - Google Fit
    - Strava
    - MyFitnessPal
  - Toggle switches để connect/disconnect

#### 17. Food/Meal Logging Screen ⭐
- **Path**: `lib/screens/food/meal_logging_screen.dart`
- **Features**:
  - Date selector (Today: March 5, 2026)
  - Calories summary: 1,847 / 2,100 kcal
  - Progress bar 88%
  - Macros: Protein 85g/120g, Carbs 210g/250g, Fat 62g/70g
  - **Breakfast section**:
    - Oatmeal with Berries (350 kcal, 7:30 AM)
    - Greek Yogurt (120 kcal, 7:45 AM)
    - [+ Add Breakfast button]
  - **Lunch section**:
    - Grilled Chicken Salad (450 kcal, 12:30 PM)
    - Brown Rice (200 kcal, 12:45 PM)
    - [+ Add Lunch button]
  - **Snacks section**:
    - Apple (95 kcal, 3:00 PM)
    - Almonds (164 kcal, 4:30 PM)
    - [+ Add Snack button]
  - **Dinner section**:
    - Grilled Salmon (367 kcal, 7:00 PM)
    - Steamed Vegetables (101 kcal, 7:15 PM)
    - [+ Add Dinner button]
  - **Quick Add buttons**:
    - Scan Barcode (gradient button)
    - Take Photo (outlined button)
- **Colors**: Orange/Green/Red/Blue cho meal types

#### 18. Workout Tracking Screen ⭐
- **Path**: `lib/screens/workout/workout_tracking_screen.dart`
- **Features**:
  - Active calories: 523 kcal (large orange card)
  - Stats: 45 min duration, 142 bpm avg HR, 850 total cal
  - **Quick Start** (horizontal scroll):
    - Running, Cycling, Swimming, Yoga, Strength
  - **Recent Workouts**:
    - Morning Run (5.2 km, 35 min, 312 kcal) - Today 7:00 AM
    - Evening Yoga (Vinyasa, 45 min, 180 kcal) - Yesterday
    - Strength Training (Upper Body, 60 min, 425 kcal) - Mar 3
  - **Weekly Activity**:
    - 5 Workouts, 4.2 Hours, 2.1k Calories
    - Bar chart showing daily calories burned
  - Start New Workout button
- **Colors**: Orange gradient theme

---

### 💎 PREMIUM SCREEN

#### Premium/Unlock Screen
- **Path**: `lib/screens/premium/premium_screen.dart`
- **Features**:
  - Premium icon với glow effect
  - Feature list:
    - 📊 Advanced Analytics
    - 🥗 Meal Planning
    - 💪 Workout Programs
    - 🎧 Priority Support
    - ☁️ Cloud Sync
    - 🚫 Ad-Free Experience
  - **Pricing cards**:
    - Monthly: $9.99/month
    - Yearly: $79.99/year (MOST POPULAR badge, Save 33%)
  - Start Free Trial button
  - "7 days free, then $79.99/year"
- **Colors**: Orange gradient cho premium badge

---

## 🎨 Design System

### Colors
- **Primary**: #00FF87 (Neon Green)
- **Dark Green**: #0A4A2E
- **Background**: #0D1B12
- **Card Background**: #1A2F23
- **Dark Navy**: #1A1F3A
- **Purple** (Sleep): #9C27B0
- **Orange** (Workout/Premium): #FF9800
- **Blue** (Steps): #2196F3
- **Cyan** (Water): #00BCD4
- **Red** (Strength): #F44336

### Gradients
- Green: Primary → Dark Green
- Background: Background → Dark Green
- Card: Card Background → Darker shade

### Components
- **GradientButton**: Green gradient với shadow
- **MetricCard**: Icon + value + unit trong card
- **Charts**: Line, Bar, Circular với fl_chart

---

## 🔗 Navigation Flow

```
App Start
  └─> Onboarding (4 màn)
       └─> Questionnaire (5 màn)
            └─> Main App
                 ├─> Home (Tab 1)
                 │    ├─> Tap Calories → Meal Logging
                 │    ├─> Tap Steps → Workout Tracking
                 │    ├─> Tap Sleep → Sleep Detail
                 │    ├─> Tap Weight → Weight Tracking
                 │    ├─> AI icon → AI Messages
                 │    ├─> Log Meal → Meal Logging
                 │    └─> Workout → Workout Tracking
                 │
                 ├─> Statistics (Tab 2)
                 │    └─> View charts & stats
                 │
                 └─> Profile (Tab 3)
                      ├─> Connected Devices → Wearables
                      └─> Unlock Premium → Premium
```

---

## ✅ Checklist Hoàn Thành

- [x] 4 Onboarding screens
- [x] 5 Questionnaire screens
- [x] Home/Dashboard với Daily Calorie chart
- [x] Statistics với 3 charts
- [x] Profile với settings
- [x] Sleep Detail với quality breakdown
- [x] Weight Tracking với BMI
- [x] AI Messages với chat interface
- [x] Wearables Connection với device list
- [x] Meal Logging với 4 meal sections
- [x] Workout Tracking với quick start
- [x] Premium screen với pricing
- [x] Navigation giữa các screens
- [x] Gradient theme & animations
- [x] Custom widgets & components

**Tổng cộng: 18 màn hình hoàn chỉnh! ✨**

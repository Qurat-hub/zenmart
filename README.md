# Zen Mart Pro

A Multi-Vendor E-Commerce Ecosystem built with Flutter + Firebase, featuring four
interconnected roles — **Super Admin**, **Vendor**, **Customer**, and **Rider** —
under one authentication system with automatic role-based dashboard routing.

Branding: *Powered by Zenvyro Labs* (logo shown on the splash screen).

---

## ⚠️ Current Build Status — Read This First

This repository is being built **incrementally, in stages**, not delivered as a
single finished drop. This commit contains a **working, compiling foundation**
plus the **first fully-implemented bonus feature (Dark Mode)** and a
**functional Wishlist feature**. It is not yet the complete platform described
in the original brief.

### ✅ Implemented and working in this stage
- Firebase-backed authentication scaffold (Email/Password sign in, customer
  self sign-up, Forgot Password, Phone OTP verification flow)
- Role-based routing (`RoleRouter`) that sends each user to the correct
  dashboard based on their Firestore `role` field
- Four dashboard shells (Super Admin, Vendor, Customer, Rider) with bottom
  navigation and a shared Settings screen
- **Dark Mode** — Light / Dark / System, using the exact palettes supplied,
  persisted locally with `shared_preferences`, applied app-wide via
  `ThemeProvider` + `MaterialApp.themeMode`
- **Wishlist** — add/remove from any product via `WishlistButton`, a
  dedicated Wishlist screen, real-time Firestore sync
  (`users/{uid}/wishlist`), and "move to cart"
- Blue-Green Material 3 design system (colors, radii, shadows) applied
  consistently across all new screens

### 🚧 Not yet implemented (next stages)
- Super Admin vendor/shop/rider/customer CRUD management screens
- Vendor product & order management screens
- Customer shop browsing, product details, checkout, live order tracking
- Rider delivery flow, live location tracking, earnings dashboard
- Real-time chat & voice calling
- Firebase Cloud Messaging push notifications for all roles
- Multi-language support (English / Urdu / Arabic) with RTL — a
  `assets/translations/en.json` placeholder exists but no localization
  delegate is wired up yet
- Coupons, QR payments, offline caching, revenue charts

Treat this as the foundation the remaining modules will be layered onto —
each subsequent stage will keep the app compiling and runnable.

---

## Project Overview

Zen Mart Pro simulates a production multi-vendor marketplace (in the spirit
of Foodpanda/Daraz/Amazon-style platforms) inside a single Flutter codebase.
One login flow, four role-specific experiences:

- 👑 **Super Admin** — owns the platform: creates vendors & shops, assigns
  shops to vendors, manages riders/customers, monitors all orders.
- 🏪 **Vendor** — manages only their assigned shop: products, categories,
  stock, incoming orders.
- 🛒 **Customer** — browses shops, manages a wishlist and cart, checks out,
  tracks orders in real time.
- 🏍 **Rider** — accepts delivery requests, tracks active deliveries, views
  earnings.

## Features (this stage)

| Feature | Status |
|---|---|
| Role-based auth & navigation | ✅ |
| Dark Mode (Light/Dark/System) | ✅ |
| Wishlist (Firestore real-time) | ✅ |
| Vendor/Order/Rider modules | 🚧 |
| Multi-language (EN/UR/AR + RTL) | 🚧 |
| Chat / Voice calling | 🚧 |
| Push notifications (FCM) | 🚧 |

## Packages Used

| Package | Purpose |
|---|---|
| `firebase_core`, `firebase_auth`, `cloud_firestore`, `firebase_storage`, `firebase_messaging` | Backend, auth, real-time database, push notifications |
| `provider` | State management (`AuthProvider`, `ThemeProvider`, `WishlistProvider`) |
| `shared_preferences` | Persist the user's theme choice locally |
| `google_fonts` | Poppins typography across the app |
| `cached_network_image`, `flutter_svg`, `shimmer` | Media loading & loading states |
| `fl_chart` | Reports & analytics charts (Super Admin — upcoming) |
| `flutter_local_notifications` | Local notification display |
| `image_picker`, `url_launcher`, `uuid`, `connectivity_plus`, `permission_handler`, `geolocator` | Supporting utilities for upcoming modules (image upload, rider location, etc.) |

## Setup Instructions

1. **Install Flutter 3.44.x** (this project targets the stable channel used
   during development) and confirm with `flutter --version`.
2. **Clone the repo** and fetch packages:
   ```bash
   flutter pub get
   ```
3. **Connect Firebase** — this repo ships with a *placeholder*
   `lib/firebase_options.dart`. You must generate your own:
   ```bash
   dart pub global activate flutterfire_cli
   flutterfire configure
   ```
   This wires up Android, iOS, and Web with your own Firebase project and
   regenerates `firebase_options.dart` automatically.
4. **Enable in Firebase Console**: Authentication (Email/Password + Phone),
   Cloud Firestore, Cloud Storage, and Cloud Messaging.
5. **Seed a Super Admin user** manually in Firestore under `users/{uid}`
   with `role: "super_admin"` (Super Admin accounts aren't self-registered
   by design — only the Super Admin creates Vendor/Rider accounts).
6. **Run the app**:
   ```bash
   flutter run
   ```

## Folder Structure

```
lib/
  main.dart                 # Firebase init + MultiProvider + MaterialApp
  firebase_options.dart      # Generated by flutterfire configure
  theme/                     # AppColors, AppTheme (light/dark ThemeData)
  providers/                 # AuthProvider, ThemeProvider, WishlistProvider
  services/                  # AuthService (Firebase Auth + Firestore)
  models/                    # UserModel, ProductModel
  screens/
    splash_screen.dart
    role_router.dart
    auth/                    # Login, Signup, Forgot Password, OTP
    super_admin/
    vendor/
    customer/                # Home, Wishlist, Cart, Profile
    rider/
    shared/                  # Shared Settings screen
  widgets/                   # CustomTextField, PrimaryButton, ThemeToggle, WishlistButton
assets/
  images/logo.png            # Zenvyro Labs branding
  translations/              # Placeholder for upcoming i18n
```

---

*Powered by Zenvyro Labs*

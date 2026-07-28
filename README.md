# Zen Mart Pro

A Multi-Vendor E-Commerce Ecosystem built with Flutter + Firebase, featuring four
interconnected roles — **Super Admin**, **Vendor**, **Customer**, and **Rider** —
under one authentication system with automatic role-based dashboard routing.

Branding: *Powered by Zenvyro Labs* (logo shown on the splash screen).

---


### ✅ Implemented and working 
- Firebase-backed authentication scaffold (Email/Password sign in, customer
  self sign-up, Forgot Password, Phone OTP verification flow)
- Role-based routing (`RoleRouter`) that sends each user to the correct
  dashboard based on their Firestore `role` field
- Four dashboard shells (Super Admin, Vendor, Customer, Rider) with bottom
  navigation and a shared Settings screen
- **Dark Mode** — Light / Dark / System, using the exact palettes supplied,
  persisted locally with `shared_preferences`, applied app-wide via
  `ThemeProvider` + `MaterialApp.themeMode`
  (`users/{uid}/wishlist`), and "move to cart"
- Blue-Green Material 3 design system (colors, radii, shadows) applied
  consistently across all new screens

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


# 📌 Project Overview

Zen Mart Pro is a complete Flutter-based multi-vendor commerce application that provides a scalable architecture for managing multiple shops, vendors, customers, orders, and delivery operations.

The application uses Firebase services for authentication, database management, and real-time data handling.

The main goal of this project is to demonstrate a real-world marketplace ecosystem with multiple interconnected user roles.

---

# 🚀 Features

## 🔐 Authentication System

- Firebase Authentication integration
- Secure email/password login
- Role-based user identification
- Automatic dashboard redirection based on user role

Supported roles:

- Super Admin
- Vendor
- Customer
- Rider

---

# 👑 Super Admin Features

The Super Admin manages the complete marketplace ecosystem.

### Dashboard

- Overview of marketplace statistics
- Vendor count
- Rider count
- Customer count
- Order monitoring

### Vendor Management

- Vendor management interface
- Create and manage vendor accounts
- Assign shops to vendors
- Monitor vendor activity

### Order Management

- View marketplace orders
- Track order status
- Manage order workflow

---

# 🏪 Vendor Features

Vendors manage their assigned shops and products.

Planned features:

- Shop management
- Product management
- Inventory updates
- Order processing
- Sales tracking

---

# 👤 Customer Features

Customers can:

- Browse shops
- View products
- Add products to wishlist
- Place orders
- Track order status

---

# 🛵 Rider Features

Riders handle delivery operations.

Planned features:

- View assigned deliveries
- Update delivery status
- Manage delivery history

---

# 🛠️ Tech Stack

## Frontend

- Flutter
- Dart
- Material Design

## Backend & Database

- Firebase Authentication
- Cloud Firestore
- Firebase Cloud Functions

## State Management

- Provider

## Development Tools

- Android Studio
- Firebase Console
- Git & GitHub

---

# 🏗️ Application Architecture

```

Zen Mart Pro

├── Authentication Layer
│
├── Role Management
│
├── Super Admin Module
│
├── Vendor Module
│
├── Customer Module
│
├── Rider Module
│
└── Firebase Backend
├── Authentication
└── Firestore Database

```

---

# 🔥 Firebase Database Structure

```

Firestore

users
|
├── superAdminUID
├── vendorUID
├── customerUID
└── riderUID

shops
|
└── shopID

products
|
└── productID

orders
|
└── orderID

````

---

# 📱 Screens Implemented

✅ Splash / Authentication Flow  
✅ Login Screen  
✅ Role Router  
✅ Super Admin Dashboard  
✅ Vendor Management Screen  
✅ Create Vendor UI  
✅ Settings Screen  

---

# 📦 Installation & Setup

## Prerequisites

- Flutter SDK installed
- Android Studio
- Firebase project configured

---

## Clone Repository

```bash
git clone https://github.com/yourusername/zen-mart-pro.git
````

---

## Install Dependencies

```bash
flutter pub get
```

---

## Configure Firebase

1. Create a Firebase project
2. Add Android/iOS applications
3. Download Firebase configuration files
4. Add them to the Flutter project
5. Enable:

   * Firebase Authentication
   * Cloud Firestore

---

## Run Application

```bash
flutter run
```

---

# 📸 Screenshots
### dasboard
![dashboard](screenshots/customer.png)


### profie
![profile](screenshots/profile.png)


### vendor
![create vendor](screenshots/createvendor.png)

### vendor
![create vendor](screenshots/settings.png)

# 📚 Packages Used

```yaml
firebase_auth
cloud_firestore
provider
firebase_core
cloud_functions
```

---

# 🔒 Security

The application uses:

* Firebase Authentication for user verification
* Role-based access control
* Firestore security rules
* User activity management

---

# 🎯 Future Enhancements

* Complete vendor onboarding workflow
* Product catalog management
* Shopping cart system
* Payment integration
* Real-time order tracking
* Push notifications
* Delivery optimization
* Multi-language support
* Dark mode support

---

# 👩‍💻 Developer

**Qurat ul Ain**

Flutter Developer | UI/UX Designer

---

# 📄 License

This project is developed for educational and portfolio purposes.



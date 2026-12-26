# Flutter E-commerce App

A Flutter e-commerce solution with a customer mobile app and an admin panel, powered by Firebase.

## 📱 Mobile App Demo

(https://github.com/user-attachments/assets/b63f4ea4-3f99-4d20-990b-9e99744f7233)

## 🖥️ Admin Panel Demo

https://github.com/user-attachments/assets/a9537e8b-1e59-4dca-92fe-d78f25315d91


## 📸 Screenshots

### Mobile App

<table align="center">
  <tr>
    <th>Home</th>
    <th>Store</th>
    <th>Cart</th>
  </tr>
  <tr>
    <td><img src="screenshots/home.jpg" width="220" alt="Home"></td>
    <td><img src="screenshots/store.jpg" width="220" alt="Store"></td>
    <td><img src="screenshots/cart.jpg" width="220" alt="Cart"></td>
  </tr>
  <tr>
    <th>Checkout</th>
    <th>Profile</th>
  </tr>
  <tr>
    <td><img src="screenshots/checkout.jpg" width="220" alt="Checkout"></td>
    <td><img src="screenshots/profile.jpg" width="220" alt="Profile"></td>
  </tr>
</table>

### Admin Panel

<p align="center">
  <img src="screenshots/admin_panel.png" width="700" alt="Admin Panel">
</p>

## ✨ Features

**Customer App**
- Onboarding, sign up, email verification and password reset
- Categories, store, bundles and product reviews
- Wishlist, cart, checkout and order tracking
- Profile, saved addresses and support chat

**Admin Panel**
- Dashboard and analytics
- Product, order and customer management
- CSV export of orders
- Customer support chat

## 🛠️ Tech Stack

- Flutter and Dart
- Firebase Authentication and Cloud Firestore
- GetX

## 🧩 State Management

GetX is used for fast development. Riverpod can be used instead if a client's project requires it.

## 🚀 Getting Started

```bash
git clone https://github.com/Dev-TalhaTariq/flutter_ecommerce_app.git
cd flutter_ecommerce_app
flutter pub get
flutterfire configure
flutter run                          # Mobile app
flutter run -t lib/main_admin.dart   # Admin panel
```

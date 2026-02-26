# Used Book Marketplace App

A modern, mobile-first marketplace platform designed for buying and selling second-hand books. This application provides a secure environment where sellers can list their used books, and buyers can purchase them after they have been vetted and approved by an administrator.

## 🚀 Features

### 👤 User Roles
- **Buyer**:
  - **Browse & Search**: Explore available books by use the search bar.
  - **Wishlist**: Save books for later consideration with real-time UI updates.
  - **Cart & Checkout**: Manage multiple items and proceed to a secure checkout.
  - **Order Tracking**: Comprehensive order status and history view.
- **Seller**:
  - **Listings Management**: Add new book listings with multiple images and detailed metadata.
  - **Smart Image Optimization**: Automatically reduces image file size without losing quality before uploading to Cloudinary.
  - **Shop Management**: Manage storefront and track active listings.
  - **Notifications**: Real-time alerts for orders and book approval status.
- **Admin**:
  - **Approval Dashboard**: Centralized dashboard to review, approve, or reject new book listings.
  - **Content Quality Control**: Ensures all marketplace listings meet platform standards.

### 🛠️ Technical Highlights
- **Performance**:
  - **Image Compression**: Uses `flutter_image_optimizer` with a "Smart Choice" logic (compares original vs. optimized size) to ensure the smallest possible file is uploaded.
  - **Reactive UI**: Built with **GetX** for smooth performance and real-time state updates.
- **Security**: Robust Authentication and data protection powered by **Firebase**.
- **Backend & storage**:
  - **Cloud Firestore**: Scalable NoSQL database for real-time data sync.
  - **Cloudinary**: High-performance CDN for image management and fast loading.
- **Clean Architecture**:
  - **Dartz**: Implementation of functional programming patterns for predictable error handling.
  - **GetIt**: Service locator for clean dependency injection and testability.

## 📦 Tech Stack
- **Framework**: [Flutter](https://flutter.dev/)
- **Language**: [Dart](https://dart.dev/)
- **Backend**: [Firebase (Auth, Firestore, Storage)](https://firebase.google.com/)
- **Images**: [Cloudinary](https://cloudinary.com/)
- **State Management**: [GetX](https://pub.dev/packages/get)
- **Image Optimizer**: [flutter_image_optimizer](https://pub.dev/packages/flutter_image_optimizer)
- **Patterns**: Functional Error Handling (Dartz) & Dependency Injection (GetIt)

## 🏁 Getting Started

### Prerequisites
- Flutter SDK (v3.0.0+)
- Firebase Project configured
- Cloudinary API Key

### Installation
1. **Clone the repository**:
   ```bash
   git clone <repository-url>
   cd used_book_marketplace_app
   ```

2. **Install dependencies**:
   ```bash
   flutter pub get
   ```

3. **Configure Firebase**:
   - Android: Place `google-services.json` in `android/app/`.
   - iOS: Place `GoogleService-Info.plist` in `ios/Runner/`.

4. **Environment Setup**:
   Ensure `lib/firebase_options.dart` and Cloudinary credentials in your repository services are correctly configured.

5. **Run the application**:
   ```bash
   flutter run
   ```

## 📁 Key Project Structure
- `lib/screens/`: Feature-based UI organization (Buyer, Seller, Admin).
- `lib/controllers/`: Business logic, input validation, and state management.
- `lib/services/`: Data layers, API integrations, and repository implementations.
- `lib/routes/`: Centralized routing and navigation using GetX.
- `lib/models/`: Strongly typed data objects.

## 📝 License
This project is licensed under the MIT License.

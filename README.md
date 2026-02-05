# Gold Price Application (Tammewar Jewellers)

Welcome to the **Gold Price Application** repository. This mobile application is a comprehensive solution designed to digitally connect **Tammewar Jewellers** with their valued customers, providing real-time transparency and a premium user experience.

## 🚀 Product Overview

In the fast-paced jewelry market, trust and timeliness are everything. The Gold Price Application bridges the gap between the jeweller and the customer by offering a real-time dashboard for gold and silver rates.

**Mission:** To empower customers with instant market data while providing the shop owner with a seamless, secure tool to manage daily rates.

---

## ✨ Key Features

### 👥 For Customers (Public Interface)
*   **Live Price Dashboard**: Instantly view the current market rates for **Gold (24k)** and **Silver (1kg)**.
*   **Market Trends**: Visual indicators (Green/Red arrows) highlight price movements, helping customers make informed buying decisions.
*   **Interactive History Charts**: Analyze price trends over the last 7, 30, or 90 days with beautiful, interactive line graphs.
*   **Quick Action Hub**:
    *   **WhatsApp Integration**: One-tap inquiry directly to the shop owner.
    *   **Store Navigation**: Integrated Google Maps for easy store visits.
    *   **Digital Catalogue**: Browse the latest jewelry collections online.

### 🛡️ For Admins (Secure Management)
*   **Secure Authentication**: Protected Admin Portal for authorized personnel only.
*   **Easy Rate Updates**: Simple, intuitive form to update daily gold and silver prices in seconds.
*   **Historical Data Management**: Full control to view, add, or correct historical price entries, ensuring data accuracy.
*   **Push Notifications** (Upcoming): Notify customers instantly of significant price drops.

---

## 🛠️ Technical Architecture

Built with a focus on performance, scalability, and aesthetics.

*   **Framework**: [Flutter](https://flutter.dev/) (Dart) - Cross-platform performance for Android & iOS.
*   **Backend**: [Firebase](https://firebase.google.com/)
    *   **Firestore**: Real-time NoSQL database for syncing prices.
    *   **Authentication**: Secure admin login.
*   **State Management**: Provider.
*   **Design**: Custom "Luxury Gold" theme, optimized for dark/light modes.

---

## 💻 Developer Guide

Follow these instructions to set up the project locally for development or building the APK.

### 1. Prerequisites
*   **Flutter SDK**: [Install Flutter](https://docs.flutter.dev/get-started/install)
*   **Firebase CLI**: For backend configuration.
*   **VS Code / Android Studio**: Recommended IDEs.

### 2. Installation
1.  **Clone the repository**:
    ```bash
    git clone https://github.com/maka-tanmay/Gold-price-application.git
    cd Gold-price-application
    ```

2.  **Install Dependencies**:
    ```bash
    flutter pub get
    ```

3.  **Firebase Configuration**:
    *   Ensure you have the `firebase_options.dart` generated for your project.
    *   Run `flutterfire configure` if setting up a fresh backend.

4.  **Run the App**:
    ```bash
    flutter run
    ```

### 3. Build for Production
To generate the release APK for Android:
```bash
flutter build apk --release
```
The output file will be located at: `build/app/outputs/flutter-apk/app-release.apk`

---

*Transforming traditional jewelry business with modern technology.*

# Tammewar Jewellers App - Feature Overview

## 🎯 App Purpose
The **Tammewar Jewellers App** is a specialized mobile application designed to bridge the gap between the jeweller and their customers. It serves a dual purpose:
1.  **For Customers**: A real-time dashboard to check daily gold and silver rates, track market trends, and easily contact the shop.
2.  **For the Admin**: A simple, secure management tool to update daily rates and maintain a historical record of prices.

---

## 📱 User Features (Customer Facing)

When a customer opens the app, they are greeted with a premium, accessible interface focused on transparency and engagement.

### 1. Live Price Dashboard
*   **Gold Rate**: Displays the current price for **Gold (10 g)** (24k Standard).
*   **Silver Rate**: Displays the current price for **Silver (1 Kg)**.
*   **Price Changes**: Visual indicators (Green/Red arrows) show if the price has gone up or down compared to the previous update, including the percentage change.

### 2. Quick Action Hub
Located at the bottom of the home screen, these buttons provide instant access to essential services:
*   **📜 History**: Opens the detailed price history screen.
*   **💬 WhatsApp**: Instantly opens a WhatsApp chat with the jeweller, pre-filled with an inquiry message.
*   **📍 Visit Us**: Launches Google Maps with navigation directly to the "Tammewar Jewellers" store in Degloor.
*   **📖 Catalogue**: Opens the digital catalogue where users can browse available jewelry designs (web link).

### 3. Price History & Trends
*   **Interactive Charts**: A beautiful line graph visualizing price trends for both Gold and Silver.
*   **Filter Options**: Users can toggle between viewing the last **7 days**, **30 days**, or **90 days** of history.
*   **Detailed List**: A scrollable list below the chart showing exact prices for specific dates.

---

## 🛡️ Admin Features (Management)

Hidden from the general public, the Admin Panel gives the shop owner full control over the data displayed in the app.

### 1. Secure Access
*   Access the admin panel via a hidden/discrete button in the app bar.
*   Protected by a secure **Admin ID** and **Password** to prevent unauthorized access.

### 2. Update Daily Prices
*   **Simple Input Form**: Admin can easily enter the new rates for:
    *   Gold (24k)
    *   Silver (1 Kg)
    *   (Optional fields for 22k/18k are available in the backend for future use).
*   **Date Selection**: Defaults to "Today," but allows backdating entries if a day was missed.

### 3. History Management
*   **Full Records**: View a complete table of every price entry ever made.
*   **Delete Entries**: Ability to remove incorrect or duplicate entries permanently from the database.
*   **Edit Capability**: (Implicit via deleting and re-adding) allows correction of mistakes.

---

## 🛠️ Technical Specifications

*   **Framework**: Flutter (Dart) - Ensures high performance on both Android and iOS.
*   **State Management**: Provider - For efficient data flow throughout the app.
*   **Data Source**: Firebase Firestore / Local Storage (depending on current implementation phase) for real-time syncing.
*   **Design System**: Custom "Gold & Dark" theme using Google Fonts (Playfair Display, Lato) for a luxurious aesthetic.

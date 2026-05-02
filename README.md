# 🛒 Talabat App

**Talabat App** is an innovative grocery list sharing application built with **Flutter**. It empowers users to organize their daily shopping efficiently through real-time sharing, responsibility assignment, and live item status tracking.

---

## 🚀 Key Features

### 🏠 Home Page
*   **Overview**: Displays all grocery lists in a clean, card-based layout.
*   **Quick Info**: Shows essential details like Title, Description, Cover Image, Item Count, and Creation Date.
*   **Status Indicator**: Highlights whether a list is "Claimed" or available for pickup.

### ➕ Create List
*   **Seamless Creation**: Easily start a new list with a custom Title, Description, and Cover Image.
*   **Detailed Items**: Add multiple grocery items including specific Quantities, Notes, or Alternatives.

### 📋 List Details
*   **Comprehensive View**: Displays detailed list information and shopping progress.
*   **Inventory Management**: Track and manage every item within the list individually.

### 🙋‍♂️ Claim List
*   **Ownership System**: Allows a user to "Claim" a list, signaling to others that they are responsible for purchasing the items.

### 🔄 Item Status
*   **Real-time Updates**: Effortlessly update the status of each item to:
    *   ⏳ **Pending** (Waiting to be picked).
    *   ✅ **Done** (Successfully purchased).
    *   ❌ **Not Available** (Out of stock).
    *   🔄 **Replaced** (Substituted with an alternative).

---

## 📸 Screenshots

<table style="width: 100%; text-align: center;">
  <tr>
    <th>Home Page</th>
    <th>Create List</th>
  </tr>
  <tr>
    <td><img src="assets/screenshots/home_page.png" width="250"></td>
    <td><img src="assets/screenshots/create_list_page.png" width="250"></td>
  </tr>
  <tr>
    <th>List Details</th>
    <th>Claimed List</th>
  </tr>
  <tr>
    <td><img src="assets/screenshots/list_details_page.png" width="250"></td>
    <td><img src="assets/screenshots/claimed_list_page.png" width="250"></td>
  </tr>
</table>

---

## 🎥 Screen Records

| 📽️ Home Flow | 📽️ Create List | 📽️ List Details |
| :---: | :---: | :---: |
| [Video Link](https://github.com/user-attachments/assets/LINK1) | [Video Link](https://github.com/user-attachments/assets/LINK2) | [Video Link](https://github.com/user-attachments/assets/LINK3) |

---

## 🛠️ Tech Stack

*   **Language:** Dart & Flutter 💙
*   **Backend:** Supabase (Real-time DB & Auth)
*   **Architecture:** Clean Architecture (Domain, Data, Presentation)
*   **State Management:** Cubit (BLoC Pattern)
*   **Navigation:** Go Router 🛣️
*   **Dependency Injection:** Injectable & GetIt
*   **UI Helpers:** Sizer & AnyImageView 🎨

---

## 📂 Project Structure

The project follows a modular structure to ensure maintainability and scalability:
```txt
lib
 ├── core                  # Shared components, constants, and utilities
 │    ├── constants
 │    ├── errors
 │    ├── navigation
 │    └── services
 └── features              # Feature-based modules
      ├── auth             # Authentication logic
      ├── home             # Main dashboard (Data, Domain, Presentation)
      ├── add_item_list    # Logic for list creation
      └── list_details     # Detailed management and item updates
```

---
## 🤝 Contributing

Contributions are welcome\! If you'd like to improve the UI or add a new feature, feel free to fork the repo and create a pull request.

-----

**Developed with ❤️ by Layan Alsubaie & Amaal Alanazi**

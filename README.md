
---


## 📄 Credits 
Developed by:
Junaid Ali (FA23-BSE-051),
Hoor Fayaz (FA23-BSE-045)



# 📱 ChatApp2

A Flutter chat application built with **Firebase Authentication** and **Cloud Firestore**.
The app supports **Email/Password login**, **Google Sign-In**, **Profile photo upload**, and a **real-time chat system**.

---

## 🚀 Features

* 🔑 User Authentication

  * Sign up with email & password
  * Login with email & password
  * Google Sign-In

* 🎨 UI & Navigation

  * Splash screen
  * Login & Signup screens
  * Upload profile photo screen
  * Chat home screen with user list
  * Real-time chats

* 💬 Chat System

  * One-to-one messaging
  * Realtime updates using Firebase Firestore

---

## 🛠️ Tech Stack

* **Flutter** (Dart)
* **Firebase Authentication**
* **Firebase Firestore**
* **Firebase Storage** (for profile photos)
* **Google Sign-In**

---


## ⚡ Getting Started

### 1️⃣ Clone the repository

```bash
git clone https://github.com/yourusername/chatapp2.git
cd chatapp2
```

### 2️⃣ Install dependencies

```bash
flutter pub get
```

### 3️⃣ Configure Firebase

* Go to [Firebase Console](https://console.firebase.google.com/)
* Create a new project
* Enable **Authentication** (Email/Password + Google)
* Enable **Cloud Firestore**
* Enable **Storage** (for profile photos)
* Download `google-services.json` and place it in:

  ```
  android/app/google-services.json
  ```

### 4️⃣ Run the app

```bash
flutter run
```

---

## 📦 Build APK

To generate the APK:

```bash
flutter build apk --release
```

---



---

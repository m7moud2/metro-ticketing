# 🚇 Smart Metro Ticketing & Mobility System

[![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev)
[![Node.js](https://img.shields.io/badge/Node.js-18+-339933?style=for-the-badge&logo=node.js&logoColor=white)](https://nodejs.org)
[![TypeScript](https://img.shields.io/badge/TypeScript-5.x-3178C6?style=for-the-badge&logo=typescript&logoColor=white)](https://www.typescriptlang.org)
[![Prisma](https://img.shields.io/badge/Prisma-ORM-2D3748?style=for-the-badge&logo=prisma&logoColor=white)](https://www.prisma.io)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg?style=for-the-badge)](https://opensource.org/licenses/MIT)

> **A modern, full-stack, contactless smart transit & ticketing platform designed to revolutionize the daily commuting experience in urban transit systems (Cairo Metro).**

---

## 📌 Table of Contents
- [Overview](#-overview)
- [System Architecture](#-system-architecture)
- [Key Features](#-key-features)
  - [Commuter Mobile App](#-commuter-mobile-app)
  - [Admin Analytics & Dashboard](#-admin-analytics--dashboard)
- [Tech Stack](#-tech-stack)
- [Project Structure](#-project-structure)
- [Getting Started](#-getting-started)
  - [Prerequisites](#prerequisites)
  - [Backend Setup](#1-backend-setup)
  - [Flutter App Setup](#2-flutter-app-setup)
- [Admin Demo Credentials](#-admin-demo-credentials)
- [Roadmap & Enhancements](#-roadmap--enhancements)
- [License](#-license)

---

## 🌟 Overview

Physical ticketing booths and turnstiles often suffer from long queues, lost paper tickets, and operational friction. **Smart Metro Ticketing** solves this by providing a unified digital ecosystem:
- **For Commuters:** Contactless QR code tickets, NFC smart card management, real-time nearest station detection, and an integrated digital wallet.
- **For Transit Operators & Admins:** Live revenue analytics, dynamic ticket validation, weekly/monthly financial reports, and in-app advertisement management.

---

## 🏗️ System Architecture

```mermaid
graph TD
    subgraph Client["Mobile Client (Flutter)"]
        UI["UI Layer (Tajawal Arabic Typography)"]
        State["State Management (BLoC & Provider)"]
        Hardware["Hardware APIs (NFC Manager, Camera/QR, GPS)"]
    end

    subgraph Backend["REST API (Node.js & TypeScript)"]
        Gateway["Express Server & Auth Middleware (JWT)"]
        Controllers["Controllers (Admin, Auth, Ticket, Wallet)"]
        Services["Business Logic & Service Layer"]
        Prisma["Prisma ORM"]
    end

    subgraph Data["Data Layer"]
        DB[(PostgreSQL / SQLite Database)]
        Storage[(Local Cache & SharedPreferences)]
    end

    UI --> State
    State --> Hardware
    State --> Gateway
    Gateway --> Controllers
    Controllers --> Services
    Services --> Prisma
    Prisma --> DB
    State --> Storage
```

---

## 🚀 Key Features

### 📱 Commuter Mobile App
- **🎟️ Instant Digital Ticketing:** Purchase single-trip, multi-trip tickets, or monthly/quarterly subscriptions in seconds.
- **⚡ Contactless Turnstile Access:**
  - **Dynamic QR Code:** Generates secure QR tokens for gate scanning with automatic timeout and validation.
  - **NFC Smart Card Support:** Read, emulate, and top-up physical NFC transit cards directly via phone sensor.
  - **Fast In-App QR Scanner:** Built with `mobile_scanner` supporting torch toggle and camera flip for high-speed gate checkout.
- **💳 Integrated Digital Wallet:**
  - Secure balance management and instant top-ups.
  - Comprehensive transaction history with detailed receipts.
  - Scan-to-Pay peer-to-peer or station QR checkout.
- **📍 Geolocation & Trip Planner:**
  - Automatic detection of nearest metro station based on live GPS coordinates.
  - Interactive route guidance, transit line status, and interchange identification.
- **🌐 Localization & Onboarding:**
  - Native RTL layout with professional Arabic typography (`Tajawal`).
  - 5-step smooth onboarding carousel guiding users through app features.

### 📊 Admin Analytics & Dashboard
- **📈 Real-Time Revenue Analytics:** Dynamic weekly and monthly revenue charts computed from actual transactions.
- **📢 Advertising Campaign Manager:** Create, update, and manage in-app banner ads and sponsored transit notifications.
- **🎫 Gate & Ticket Monitoring:** Live auditing of active, scanned, and expired tickets.
- **🔒 Role-Based Access Control:** Secure admin authentication with restricted endpoints.

---

## 💻 Tech Stack

| Domain | Technologies & Libraries |
| :--- | :--- |
| **Mobile Application** | **Flutter 3.x**, **Dart 3.x**, Clean Architecture |
| **State Management** | **BLoC / Provider** pattern |
| **Hardware Integrations** | `nfc_manager`, `mobile_scanner`, `location`, `device_info_plus` |
| **Networking & API** | `dio`, RESTful JSON APIs |
| **UI & Assets** | Google Fonts (`Tajawal`), `flutter_svg`, `lucide_icons` |
| **Backend Engine** | **Node.js**, **Express.js**, **TypeScript** |
| **ORM & Database** | **Prisma ORM**, PostgreSQL / SQLite |
| **Authentication & Security** | JWT, `bcryptjs`, `express-validator`, Role-Based Access Control (RBAC) |

---

## 📁 Project Structure

```bash
metro_ticketing/
├── android/                  # Native Android configuration (NFC, Camera permissions)
├── assets/                   # Fonts (Tajawal), Icons, and localized assets
├── backend/                  # Node.js & TypeScript Backend API
│   ├── prisma/               # Database schema & migrations
│   ├── src/
│   │   ├── controllers/      # Admin, Auth, Ticket, and Wallet controllers
│   │   ├── middlewares/      # JWT auth, error handlers, and validators
│   │   ├── routes/           # REST endpoints
│   │   ├── services/         # Core business logic services
│   │   └── server.ts         # Main Express server entrypoint
│   └── package.json
├── lib/                      # Flutter client application
│   ├── core/                 # Configs, theme, utilities, network services
│   ├── features/
│   │   ├── admin/            # Admin dashboard, revenue charts, ad controls
│   │   ├── auth/             # Login, Signup, Admin portal
│   │   ├── entry/            # Station entry flow (QR / NFC selection)
│   │   ├── nfc/              # NFC card reading and writing
│   │   ├── scan/             # Camera QR code scanner overlay
│   │   ├── stations/         # Metro lines, nearest station locator
│   │   ├── tickets/          # Ticket purchasing, digital ticket display
│   │   ├── trip_planner/     # Route calculator and line status
│   │   └── wallet/           # Digital wallet balance and top-up
│   └── main.dart             # Flutter app entry point
└── pubspec.yaml              # Flutter dependencies and assets
```

---

## ⚡ Getting Started

### Prerequisites
- [Flutter SDK](https://docs.flutter.dev/get-started/install) (`>= 3.0.0`)
- [Node.js](https://nodejs.org/) (`>= 18.x`) & `npm`
- Android Studio / Xcode for device simulation or physical device with NFC

### 1. Backend Setup
```bash
# Navigate to backend directory
cd backend

# Install dependencies
npm install

# Setup environment variables (create .env based on .env.example)
cp .env.example .env

# Run database migrations
npx prisma migrate dev

# Start the development server
npm run dev
```
> The API will start on `http://localhost:3000` (or your local IP address).

### 2. Flutter App Setup
```bash
# From the project root
flutter pub get

# (Optional) Update backend URL in lib/core/config/api_config.dart with your local network IP

# Run on connected device
flutter run
```

---

## 🔐 Admin Demo Credentials

For testing and reviewing the administrative dashboard:
- **Email:** `admin@metro.com`
- **Password:** `admin123`

---

## 🗺️ Roadmap & Enhancements
- [ ] Apple Pay & Google Pay gateway integration.
- [ ] Push notifications for train delays and line maintenance.
- [ ] Offline validation via cryptographically signed QR tokens.
- [ ] Integration with Cairo Metro real-time API (when available).

---

## 📄 License
This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

<p align="center">
  Developed with ❤️ by <b>Mahmoud Abdelkawy</b>
</p>

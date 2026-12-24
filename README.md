# 🏥 Medical App – Healthcare & Doctor Booking

A modern healthcare mobile application built with **Flutter, Dart, and Supabase**, designed to connect patients with doctors, manage appointments, and enable real-time communication.

Built using **Clean Architecture**, Cubit/BLoC, and centralized dependency injection to ensure maintainability, scalability, and testability.

---

## 📱 About The Project

Medical App provides patients with a complete healthcare experience, allowing them to explore medical specialties, discover doctors, book appointments, manage bookings, and communicate through chat.

## 📸 App Screenshots

### 🚀 Splash & Onboarding
<p align="center">
  <img src="assets/images/splash_screen.png" width="210" alt="Splash Screen"/>
  <img src="assets/images/onboarding_screenshots.png" width="210" alt="Onboarding 1"/>
  <img src="assets/images/onboarding_screenshots2.png" width="210" alt="Onboarding 2"/>
  <img src="assets/images/onboarding_screenshots3.png" width="210" alt="Onboarding 3"/>
</p>

### 🔐 Authentication & Password Recovery
<p align="center">
  <img src="assets/images/login_screenshots.jpg" width="210" alt="Login"/>
  <img src="assets/images/login _wrong_password.jpg" width="210" alt="Login Validation"/>
  <img src="assets/images/sign_up_screenshots.jpg" width="210" alt="Sign Up"/>
  <img src="assets/images/reset_password.png" width="210" alt="Password Recovery"/>
  <img src="assets/images/reset_verify_code.png" width="210" alt="Verification Code"/>
  <img src="assets/images/create_new_password.png" width="210" alt="New Password"/>
</p>

### 🏠 Home & Doctors
<p align="center">
  <img src="assets/images/home_screenshots.jpg" width="210" alt="Home"/>
  <img src="assets/images/top_doctor_screenshots.jpg" width="210" alt="Top Doctors"/>
  <img src="assets/images/doctor_detail_screenshots.jpg" width="210" alt="Doctor Details"/>
</p>

### 💬 Chat & Conversations
<p align="center">
  <img src="assets/images/conversations_history_screenshots.jpg" width="210" alt="Conversations"/>
  <img src="assets/images/chat_with_doctor_screenshots.jpg" width="210" alt="Chat"/>
</p>

### 📅 Appointment Booking
<p align="center">
  <img src="assets/images/schedule_screenshots.jpg" width="210" alt="Appointment Booking"/>
</p>

### 👤 Profile & Logout
<p align="center">
  <img src="assets/images/profile_screenshots.jpg" width="210" alt="Profile"/>
  <img src="assets/images/log_out_screenshots.jpg" width="210" alt="Logout"/>
</p>

---

## ✨ Features

### 🔐 Authentication & User Management
- User registration and login using Supabase Auth.
- Google Sign-In integration.
- Password reset and recovery.
- Email verification support.
- Session management.
- Centralized authentication error handling.

### 👤 User Profile
- View and update personal information.
- Upload and update profile pictures using Supabase Storage.
- Manage medical information:
  - Full name and email.
  - Phone number and date of birth.
  - Gender and blood type.

### 🩺 Doctors & Medical Specialties
- Browse medical specialties.
- Explore doctors by specialty.
- Search for doctors.
- View doctor profiles and ratings.
- Retrieve doctor information from Supabase.

### 📅 Appointment Booking
- Book appointments with doctors.
- Select available dates and time slots.
- Retrieve booked slots using PostgreSQL RPC.
- Prevent booking unavailable time slots.
- Manage upcoming, completed, and canceled appointments.
- Cancel pending appointments.

### 💬 Real-Time Chat
- Patient-to-doctor conversations.
- Send and receive messages.
- Retrieve conversation history and messages.
- Real-time updates using Supabase Realtime.
- Stream-based message handling.
- Realtime subscription management.

**Note:** The current authentication system supports patients only. Doctor accounts are not yet implemented.

### 💾 Local Data Storage
- SQLite database integration.
- Local data persistence.
- Structured database management.

---

## 🛠️ Tech Stack & Skills

### Core Technologies
- **Flutter & Dart:** Cross-platform application development.
- **Supabase:** Backend as a Service.
- **PostgreSQL:** Relational database management.
- **Supabase Auth:** User authentication.
- **Supabase Storage:** Image storage.
- **Supabase Realtime:** Real-time communication.
- **SQLite:** Local database management.

### Architecture & State Management
- **Clean Architecture:** Data, Domain, and Presentation layers.
- **Feature-Based Structure:** Modular and scalable organization.
- **Cubit & BLoC:** Reactive state management.
- **Equatable:** State comparison.
- **GetIt:** Dependency Injection (Service Locator).
- **Repository Pattern:** Separation of business logic and data sources.
- **Use Cases:** Encapsulation of application business logic.
- **SOLID Principles:** Maintainable and extensible code.

### Backend & Data Management
- `supabase_flutter` – Supabase integration.
- `flutter_dotenv` – Environment configuration.
- `google_sign_in` – Google authentication.
- PostgreSQL – Database design and relationships.
- RPC Functions – Server-side database operations.
- Row Level Security (RLS) – Database access control.
- Supabase Realtime – Database change subscriptions.

### Functional Programming & Error Handling
- **Dartz & Either:** Functional error handling.
- Custom Exceptions and Failures.
- Centralized Error Handler.
- Network error handling.
- Authentication error mapping.
- PostgreSQL and PostgREST exception handling.
- Data parsing and unknown error handling.

### Local Storage & Media
- `sqflite` – SQLite integration.
- `path` – Path management.
- `path_provider` – Application storage directories.
- `image_picker` – Image selection.
- `cached_network_image` – Image caching.
- `flutter_svg` – SVG rendering.
- `shared_preferences` – Local key-value storage.

### Development & Testing
- Unit Testing.
- Widget Testing.
- Flutter Analyze.
- Reusable Widgets.
- Modular and testable code.

---

## 🏗️ Architecture

The application follows **Clean Architecture**, separating responsibilities into three layers:

| Layer | Responsibility |
|---|---|
| Data | Models, Data Sources, Repository Implementations |
| Domain | Entities, Repository Contracts, Use Cases |
| Presentation | Views, Widgets, Cubits, States |

### Dependency Flow

```text
Presentation
     |
     v
   Domain
     ^
     |
    Data
```

The Domain layer remains independent of external frameworks and implementation details.

### Project Structure

```text
lib/
├── core/
│   ├── clients/
│   ├── di/
│   ├── entities/
│   ├── enums/
│   ├── error/
│   ├── models/
│   ├── utils/
│   ├── widgets/
│   └── constants/
│
├── feature/
│   ├── auth/
│   ├── profile/
│   ├── doctors/
│   ├── booking/
│   └── chat/
│
├── main.dart
└── app.dart
```

Each feature follows the Data, Domain, and Presentation structure.

---

## 🗄️ Database Design

The application uses **Supabase PostgreSQL**.

### Main Tables

| Table | Description |
|---|---|
| profiles | Patient profile information |
| medical_specialties | Medical specialties |
| doctors | Doctor information |
| appointments | Appointment records |
| conversations | Chat conversations |
| messages | Chat messages |

### Database Concepts
- UUID identifiers.
- Foreign Key relationships.
- Unique and Check constraints.
- Row Level Security (RLS).
- PostgreSQL RPC Functions.
- Supabase Realtime Publication.

**RPC Function:** `get_booked_times` – Retrieves booked time slots for a selected doctor and date.

---

## 🔌 Dependency Injection

Uses **GetIt** for centralized registration and management of:

- Clients.
- Remote and Local Data Sources.
- Repository Implementations.
- Use Cases.
- Cubits.

This improves dependency management, testability, and separation of concerns.

## 🔐 Security

- Supabase Authentication.
- PostgreSQL Row Level Security.
- Environment variables using `.env`.
- Restricted access to user-specific data.
- Secure session management.
- Supabase public/publishable key for client-side configuration.

**Important:** Never commit `.env` files or Supabase Service Role Keys to GitHub.

---

## 🚀 Getting Started

### Prerequisites
- Flutter SDK.
- Dart SDK.
- Android Studio or VS Code.
- Supabase account and configured project.

### 1. Clone Repository

```bash
git clone https://github.com/ismailr11104-max/medical_app.git
cd medical_app
```

### 2. Install Dependencies

```bash
flutter pub get
```

### 3. Configure Environment Variables

Create a `.env` file in the project root:

```env
SUPABASE_URL=YOUR_SUPABASE_URL
SUPABASE_ANON_KEY=YOUR_SUPABASE_PUBLIC_KEY
GOOGLE_WEB_CLIENT_ID=YOUR_GOOGLE_WEB_CLIENT_ID
```

Use the exact variable names configured in your application.

### 4. Configure Supabase

- Create the required database tables.
- Configure Authentication and Google Sign-In.
- Set up RLS policies.
- Create required RPC functions.
- Configure the Storage bucket.
- Enable Realtime for the messages table.

### 5. Run Application

```bash
flutter run
```

---

## 🧪 Testing & Code Quality

Run tests:

```bash
flutter test
```

Analyze code:

```bash
flutter analyze
```

---

## 🎯 Skills Demonstrated

- Flutter Cross-Platform Development.
- Dart Programming.
- Clean Architecture.
- SOLID Principles.
- Repository Pattern.
- Use Case Pattern.
- Cubit & BLoC State Management.
- Dependency Injection with GetIt.
- RESTful Backend Integration.
- Supabase Authentication.
- PostgreSQL Database Design.
- Supabase Realtime.
- SQLite Local Persistence.
- Functional Programming with Dartz.
- Centralized Error Handling.
- Exception and Failure Management.
- Asynchronous Programming and Streams.
- Image Uploading and Caching.
- Unit & Widget Testing.
- Modular and Reusable UI Development.
- Secure Environment Configuration.

---

## 👨‍💻 Developer

**Ismail AbuShnanb**

Flutter Developer | Mobile App Developer

- **GitHub:** [ismailr11104-max](https://github.com/ismailr11104-max)
- **Email:** ismail.r.abushnanb@gmail.com

---

## 📄 License

Developed for educational and portfolio purposes.
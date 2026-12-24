# 🏥 Medical App – Healthcare & Doctor Booking

A modern healthcare mobile application built with **Flutter and Supabase**, designed to connect
patients with doctors, simplify appointment booking, and provide real-time communication.

The application follows **Clean Architecture** principles, with a scalable and maintainable
codebase, centralized dependency injection, and reactive state management.

---

## 📱 About The Project

Medical App is a healthcare application that allows patients to explore medical specialties,
discover doctors, view doctor profiles, book appointments, manage their bookings, and communicate
through chat.

The main goal is to provide a simple and organized healthcare experience while maintaining clean,
reusable, and testable code.

---

## 📸 App Screenshots

Explore the user interface and experience of Medical App.

### 🚀 Splash & Onboarding

<p align="center">
  <img src="assets/images/splash_screen.png" width="210" alt="Splash Screen"/>
  <img src="assets/images/onboarding_screenshots.png" width="210" alt="Onboarding 1"/>
  <img src="assets/images/onboarding_screenshots2.png" width="210" alt="Onboarding 2"/>
  <img src="assets/images/onboarding_screenshots3.png" width="210" alt="Onboarding 3"/>
</p>

### 🔐 Authentication & Password Recovery

<p align="center">
  <img src="assets/images/login_screenshots.jpg" width="210" alt="Login Screen"/>
  <img src="assets/images/login _wrong_password.jpg" width="210" alt="Login Validation"/>
  <img src="assets/images/sign_up_screenshots.jpg" width="210" alt="Sign Up Screen"/>
</p>

<p align="center">
  <img src="assets/images/reset_password.png" width="210" alt="Forgot Password"/>
  <img src="assets/images/reset_verify_code.png" width="210" alt="Verification Code"/>
  <img src="assets/images/create_new_password.png" width="210" alt="Create New Password"/>
</p>

### 🏠 Home & Doctors

<p align="center">
  <img src="assets/images/home_screenshots.jpg" width="210" alt="Home Screen"/>
  <img src="assets/images/top_doctor_screenshots.jpg" width="210" alt="Top Doctors"/>
  <img src="assets/images/doctor_detail_screenshots.jpg" width="210" alt="Doctor Details & Booking"/>
</p>

### 💬 Chat & Conversations

<p align="center">
  <img src="assets/images/conversations_history_screenshots.jpg" width="210" alt="Messages List"/>
  <img src="assets/images/chat_with_doctor_screenshots.jpg" width="210" alt="Chat Conversation"/>
</p>

### 👤 Profile & Logout

<p align="center">
  <img src="assets/images/profile_screenshots.jpg" width="210" alt="User Profile"/>
  <img src="assets/images/log_out_screenshots.jpg" width="210" alt="Logout Confirmation"/>
</p>

---

## ✨ Features

### 🔐 Authentication & User Management

- User registration and login.
- Supabase Authentication integration.
- Google Sign-In integration.
- Password reset and recovery.
- Email verification support.
- Session management.
- Centralized authentication error handling.

### 👤 User Profile

- View and manage personal information.
- Edit profile details.
- Update profile picture.
- Upload profile images to Supabase Storage.
- Support for personal medical information:
    - Full name.
    - Email address.
    - Phone number.
    - Date of birth.
    - Gender.
    - Blood type.

### 🩺 Doctors & Medical Specialties

- Browse available medical specialties.
- Explore doctors by specialty.
- View doctor information and profiles.
- Doctor details screen.
- Display doctor ratings and information.
- Search for doctors.
- Direct Supabase data integration.

### 📅 Appointment Booking

- Book appointments with doctors.
- Select an appointment date.
- Select an available time slot.
- Retrieve booked time slots.
- Prevent booking unavailable time slots.
- Manage appointment status.
- View upcoming appointments.
- View completed appointments.
- View canceled appointments.
- Cancel pending appointments.
- Supabase RPC integration for retrieving booked time slots.

### 💬 Real-Time Chat

- Patient-to-doctor conversations.
- Send and receive messages.
- Retrieve conversation history.
- Retrieve messages by conversation.
- Real-time message updates using Supabase Realtime.
- Stream-based message handling.
- Subscription management.

**Note:** The chat system is designed around the patient authentication model. Doctor accounts are
not currently part of the authentication system.

### 💾 Local Data Storage

- SQLite local database integration.
- Local data persistence.
- Structured local database management.
- Support for storing application data locally.

### ⚠️ Error Handling

- Centralized error handling.
- Custom application exceptions.
- Network error handling.
- Authentication error mapping.
- PostgreSQL and PostgREST error handling.
- User-friendly error messages.
- Failure-based error management.

---

## 🛠️ Tech Stack & Technologies

### Core Technologies

| Technology        | Purpose                       |
|-------------------|-------------------------------|
| Flutter           | Cross-platform UI development |
| Dart              | Programming language          |
| Supabase          | Backend as a Service          |
| PostgreSQL        | Relational database           |
| Supabase Auth     | Authentication                |
| Supabase Storage  | Image storage                 |
| Supabase Realtime | Real-time communication       |
| SQLite            | Local database                |

### State Management & Architecture

| Package      | Purpose                           |
|--------------|-----------------------------------|
| flutter_bloc | State management                  |
| Cubit        | Lightweight state management      |
| Equatable    | State comparison                  |
| get_it       | Dependency injection              |
| dartz        | Functional programming and Either |

### Backend & Data Management

| Package          | Purpose                   |
|------------------|---------------------------|
| supabase_flutter | Supabase integration      |
| flutter_dotenv   | Environment configuration |
| google_sign_in   | Google authentication     |

### Local Storage & Media

| Package              | Purpose                         |
|----------------------|---------------------------------|
| sqflite              | SQLite database                 |
| path                 | Database path management        |
| path_provider        | Application storage directories |
| image_picker         | Image selection                 |
| cached_network_image | Network image loading           |
| flutter_svg          | SVG rendering                   |
| shared_preferences   | Local key-value preferences     |

---

## 🏗️ Architecture

The application follows **Clean Architecture**, separating the codebase into three main layers:

### 1. Data Layer

Responsible for external data sources and data management.

- Models.
- Remote Data Sources.
- Local Data Sources.
- Repository Implementations.
- API and database communication.

### 2. Domain Layer

Contains the core business logic and application rules.

- Entities.
- Repository Contracts.
- Use Cases.
- Business Logic.

### 3. Presentation Layer

Responsible for the user interface and state management.

- Screens and Views.
- Reusable Widgets.
- Cubits.
- States.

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

The Domain Layer remains independent of external frameworks and implementation details.

---

## 📂 Project Structure

The project uses a feature-based folder structure:

```text
lib/
│
├── core/
│   ├── clients/
│   │   ├── auth_client.dart
│   │   ├── database_client.dart
│   │   └── supabase_realtime_client.dart
│   │
│   ├── di/
│   │   └── service_locator.dart
│   │
│   ├── entities/
│   │   ├── user_entity.dart
│   │   ├── doctor_entity.dart
│   │   └── ...
│   │
│   ├── enums/
│   │   └── response_status.dart
│   │
│   ├── error/
│   │   ├── exceptions.dart
│   │   ├── failures.dart
│   │   └── error_handler.dart
│   │
│   ├── models/
│   ├── utils/
│   ├── widgets/
│   └── constants/
│
├── feature/
│   │
│   ├── auth/
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   │
│   ├── profile/
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   │
│   ├── doctors/
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   │
│   ├── booking/
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   │
│   └── chat/
│       ├── data/
│       ├── domain/
│       └── presentation/
│
├── main.dart
└── app.dart
```

*Note: This is a representative structure; individual files and feature names may vary in the
current repository.*

---

## 🗄️ Database Design

The backend uses Supabase with PostgreSQL.

### Main Database Tables

| Table               | Description                 |
|---------------------|-----------------------------|
| profiles            | Patient profile information |
| medical_specialties | Medical specialties         |
| doctors             | Doctor information          |
| appointments        | Patient appointment records |
| conversations       | Chat conversations          |
| messages            | Chat messages               |

### Database Relationships

- Each patient profile is associated with an authenticated Supabase user.
- Doctors are associated with their medical specialties.
- Appointments connect patients with doctors.
- Conversations organize messages between patients and doctors.
- Messages belong to conversations and contain sender information.

### Database Features

- UUID-based identifiers.
- Foreign key relationships.
- Unique and check constraints.
- Row Level Security (RLS).
- PostgreSQL RPC functions.
- Supabase Realtime Publication.

### RPC Functions

The application uses PostgreSQL functions for database operations that require server-side logic.

Example:

```sql
get_booked_times
```

Used to retrieve booked appointment time slots for a selected doctor and date.

---

## 🔄 State Management

The application uses **Cubit and BLoC** through `flutter_bloc`.

Cubit is used to manage feature states such as:

- Authentication.
- User profile.
- Doctor details.
- Specialty doctors.
- Appointment booking.
- My appointments.
- Chat conversations and messages.

The application uses a centralized response status:

```dart
enum ResponseStatus {
  initial,
  loading,
  success,
  error,
}
```

This provides consistent state handling across different features.

---

## 🔌 Dependency Injection

The application uses `get_it` as a service locator.

Dependencies are registered centrally to manage:

- Clients.
- Data Sources.
- Repository Implementations.
- Use Cases.
- Cubits.

This reduces tight coupling and makes the application easier to maintain and test.

---

## ⚠️ Error Handling Strategy

A centralized error-handling approach is used to convert technical exceptions into application
failures.

Supported error categories include:

- Network Exceptions.
- Authentication Exceptions.
- PostgreSQL Exceptions.
- PostgREST Exceptions.
- Data Parsing Errors.
- Unknown Errors.

The application uses `dartz` and `Either` to represent successful and failed operations.

Example:

```dart
Either<Failure, T>
```

This allows the application to handle errors explicitly without relying on uncaught exceptions
throughout the presentation layer.

---

## 🔐 Security

Security considerations include:

- Supabase Authentication.
- PostgreSQL Row Level Security.
- Database relationships and constraints.
- Environment variables for application configuration.
- Restricted access to user-specific data.
- Secure handling of authenticated sessions.

**Important:** Never commit your `.env` file or private service-role keys to GitHub. Only use the
Supabase public/publishable client key in the Flutter application.

---

## 🚀 Getting Started

### Prerequisites

- Flutter SDK.
- Dart SDK.
- Android Studio or VS Code.
- Supabase account.
- Configured Supabase project.

### 1. Clone the Repository

```bash
git clone https://github.com/ismailr11104-max/medical_app.git
```

```bash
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

Use the actual environment variable names expected by your application.

### 4. Configure Supabase

- Create a Supabase project.
- Configure Authentication.
- Create the required PostgreSQL tables.
- Configure Row Level Security policies.
- Create the required RPC functions.
- Configure the Storage bucket for profile images.
- Enable Realtime for the messages table.

### 5. Run the Application

```bash
flutter run
```

---

## 🧪 Testing

The project architecture supports unit and widget testing.

Run tests using:

```bash
flutter test
```

Check code quality using:

```bash
flutter analyze
```

---

## 🎯 Project Goals

This project was developed to strengthen practical skills in:

- Flutter application development.
- Clean Architecture implementation.
- State management with Cubit and BLoC.
- Backend integration with Supabase.
- PostgreSQL database design.
- Real-time communication.
- Dependency Injection.
- Error handling and exception management.
- Local database integration.
- Scalable and maintainable application development.

---

## 👨‍💻 Developer

**Ismail AbuShnanb**

Flutter Developer | Mobile App Developer

- GitHub: [ismailr11104-max](https://github.com/ismailr11104-max)
- Email: ismail.r.abushnanb@gmail.com

---

## 📄 License

This project is developed for educational and portfolio purposes.
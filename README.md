# EduLearn – Full-Stack E-Learning Platform

EduLearn is a full-stack e-learning platform designed to connect teachers and students through a structured digital learning environment.

The platform enables teachers to create and manage courses, organize learning sessions, upload educational videos and assignments, and evaluate student submissions. Students can explore courses, access learning materials, submit assignments, and track their grades and feedback.

The project consists of a cross-platform Flutter mobile application and a RESTful backend API built with Node.js and TypeScript.

---

## Project Overview

EduLearn is built around two main components:

### 1. Mobile Application

A Flutter-based application that provides dedicated experiences for students and teachers.

**Key Features:**
- User authentication and role selection (Student / Teacher).
- Student and teacher registration.
- Email verification using OTP.
- Forgot password and password reset.
- JWT access and refresh token management.
- Interactive onboarding experience.
- User profile management.
- Home dashboard.

### 2. Backend API

A RESTful API built with Node.js, Express, TypeScript, and MongoDB.

**Key Features:**
- Role-Based Access Control (RBAC).
- JWT authentication and refresh token flow.
- Secure password hashing using bcrypt.
- Email verification and OTP-based password recovery.
- Course creation, editing, retrieval, and deletion.
- Course sessions and module management.
- Video uploads and playlist reordering using Cloudinary.
- Educational materials and assignment management.
- Student assignment submissions.
- Assignment grading and teacher feedback.
- Request validation using Zod.
- API documentation using Swagger / OpenAPI 3.0.

**Live API Documentation:**  
[Explore EduLearn Swagger](https://edulearn-gray.vercel.app/api-docs)

---

## Tech Stack

| Category | Mobile | Backend |
|---|---|---|
| Language | Dart | TypeScript |
| Framework | Flutter | Node.js / Express |
| Architecture | Clean Architecture | Modular Layered Architecture |
| State Management | BLoC / Cubit | — |
| Networking | Dio | REST API |
| Database | Local Storage | MongoDB / Mongoose |
| Authentication | Secure Token Storage | JWT / bcrypt |
| Dependency Injection | GetIt | — |
| Media Storage | — | Cloudinary |
| Validation | — | Zod |
| API Documentation | — | Swagger |

### Additional Technologies

**Mobile:**
- Equatable
- Freezed
- JSON Serializable
- Shared Preferences
- Flutter Secure Storage
- Flutter Animate

**Backend:**
- Multer
- Nodemailer
- Helmet
- Express Rate Limit
- Morgan

---

## Architecture & Project Structure

The repository follows a Monorepo structure, keeping the mobile application and backend API in one Git repository while maintaining separate project configurations.

```text
EduLearn/
│
├── mobile/                 # Flutter Mobile Application
│   ├── assets/
│   ├── lib/
│   │   ├── core/
│   │   ├── feature/
│   │   ├── edulearn_app.dart
│   │   └── main.dart
│   ├── test/
│   └── pubspec.yaml
│
├── backend/                # Node.js Backend API
│   ├── src/
│   │   ├── DB/
│   │   ├── config/
│   │   ├── error/
│   │   ├── middleware/
│   │   ├── modules/
│   │   ├── types/
│   │   └── utils/
│   ├── package.json
│   ├── tsconfig.json
│   └── vercel.json
│
└── README.md
```

### Mobile Architecture

The Flutter application follows Clean Architecture principles, separating responsibilities into three main layers:

- **Data Layer:** Models, data sources, and repository implementations.
- **Domain Layer:** Entities, use cases, and repository contracts.
- **Presentation Layer:** Screens, Cubits, BLoCs, and UI components.

### Backend Architecture

The backend uses a modular, layered structure to organize application functionality.

- **Database Layer:** MongoDB models, schemas, and repositories.
- **Modules:** Feature-specific controllers, services, responses, and DTOs.
- **Middleware:** Authentication, authorization, file uploads, and request validation.
- **Core Utilities:** Configuration, error handling, Cloudinary integration, and Swagger definitions.

---

## Getting Started

To run EduLearn locally, you need to configure and run the mobile application and backend separately.

### Prerequisites

- Flutter SDK (compatible with the project version).
- Dart SDK.
- Node.js >= 22.11.0.
- MongoDB instance (Local or MongoDB Atlas).
- Cloudinary account for media uploads.
- Git.

### 1. Clone the Repository

```bash
git clone https://github.com/MohammedAbdEl-Fatah/Edulearn-FullStackMobile.git

cd Edulearn-FullStackMobile
```

### 2. Backend Setup

Navigate to the backend directory:

```bash
cd backend
npm install
```

Create a `.env` or `.env.local` file in the backend root directory:

```env
PORT=8000

MONGODB_URI=your_mongodb_connection_string

JWT_SECRET=your_jwt_secret
REFRESH_TOKEN_SECRET=your_refresh_token_secret

CLOUDINARY_CLOUD_NAME=your_cloud_name
CLOUDINARY_API_KEY=your_api_key
CLOUDINARY_API_SECRET=your_api_secret

EMAIL_HOST=smtp.gmail.com
EMAIL_PORT=587
EMAIL_USER=your_email@gmail.com
EMAIL_PASS=your_email_app_password
```

Build the TypeScript project:

```bash
npm run build
```

Start the development server:

```bash
npm run dev:run
```

The local API will be available at:

`http://localhost:8000/api/v1`

Swagger Documentation:

`http://localhost:8000/api-docs`

### 3. Mobile Setup

Open another terminal and navigate to the mobile directory:

```bash
cd mobile
flutter pub get
```

Configure the mobile application's environment variables and API base URL according to the project's configuration.

Run code generation:

```bash
dart run build_runner build --delete-conflicting-outputs
```

Run the application:

```bash
flutter run
```

---

## API Documentation

The backend provides interactive Swagger documentation covering the available REST API endpoints.

**Production API Documentation:**

[https://edulearn-gray.vercel.app/api-docs](https://edulearn-gray.vercel.app/api-docs)

**Main API Modules:**

| Module | Main Responsibilities |
|---|---|
| Authentication | Registration, login, email verification, token refresh |
| User | User profile management |
| Course | Course creation and management |
| Session | Course session management |
| Video | Video uploads, retrieval, and reordering |
| File & Assignment | Educational materials, submissions, grading, and feedback |

---

## Development & Testing

### Mobile

Run Flutter tests:

```bash
cd mobile
flutter test
```

Run tests with coverage:

```bash
flutter test --coverage
```

### Backend

Build the TypeScript project:

```bash
cd backend
npm run build
```

Run the development server:

```bash
npm run dev:run
```

---

## Future Improvements

- Expand the mobile course management experience.
- Improve student learning progress tracking.
- Add more comprehensive automated tests.
- Enhance the user experience for teachers and students.
- Continue improving authentication and application security.

---

## Developer

**Mohammed Mohammed Abd Elfatah**

- GitHub: [MohammedAbdEl-Fatah](https://github.com/MohammedAbdEl-Fatah)
- Email: mohammedabdelfatah837@gmail.com

---

## License

This project is currently maintained as a personal development project.

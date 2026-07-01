# SecureAuthApp

A secure user registration and login system built with Java Servlets, JSP, and MySQL, focused on authentication security best practices.

## Features

- User registration with strong password validation (min 8 characters, uppercase, lowercase, digit, special character)
- BCrypt password hashing — passwords are never stored in plain text
- SQL injection prevention using PreparedStatement for all database queries
- Server-side session management with auto-expiry (30 minutes of inactivity)
- Duplicate username/email prevention at both application and database level
- Clean, layered architecture (Model–DAO–Servlet–Util)

## Tech Stack

- **Backend:** Java, Java Servlets, JSP
- **Server:** Apache Tomcat 11
- **Database:** MySQL
- **Security:** BCrypt (jBCrypt)
- **Build Tool:** Maven

## Architecture
src/main/java/com/secureauth/
├── model/      → User.java (data model)
├── dao/        → UserDAO.java (database operations)
├── servlet/    → RegisterServlet, LoginServlet, LogoutServlet (controllers)
└── util/       → DBConnection.java, PasswordUtil.java (helpers)

## How It Works

1. User registers via `register.jsp` → input is validated → password is hashed with BCrypt → user is saved to MySQL
2. User logs in via `login.jsp` → credentials are verified → a session is created
3. Authenticated users are redirected to `dashboard.jsp`, protected by a session check
4. Logging out invalidates the session

## Setup

1. Create the MySQL database using the schema in `users` table (id, username, email, password_hash, created_at)
2. Update database credentials in `DBConnection.java`
3. Run on Apache Tomcat via Eclipse or any Maven-based IDE
4. Access via `http://localhost:<port>/SecureAuthApp2/`

## Security Highlights

- Passwords hashed with BCrypt (cost factor 12), never stored or logged in plain text
- All SQL queries use PreparedStatement to prevent SQL injection
- Generic login error messages to prevent username enumeration
- Session timeout to reduce session hijacking risk
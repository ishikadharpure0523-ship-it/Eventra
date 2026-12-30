# Eventra — Event Registration Portal

Eventra is a web-based event registration and management application developed using Java Servlets, JSP, JDBC, and MySQL. It allows users to explore events, register for them, manage their bookings, and cancel registrations. Administrators can add events and manage event information and bookings.

## Features

### User Features
- User registration and login
- Browse available events
- View event details, including venue, date, time, price, and capacity
- Book events after logging in
- View personal bookings
- Cancel event bookings
- Prevent duplicate registrations for the same event

### Admin Features
- Admin dashboard
- Add new events
- View and manage existing events
- View event bookings
- Role-based access to administrative pages

### Security Features
- Password hashing using PBKDF2 with HMAC-SHA256
- Verification of passwords against stored hashes
- Automatic upgrade of legacy plain-text passwords after successful login
- Session ID regeneration after successful login
- Database credentials read from environment variables
- Prepared statements for database operations

## Technology Stack

| Component | Technology |
|---|---|
| Programming Language | Java |
| Server-side | Java Servlets, JSP |
| Database Connectivity | JDBC |
| Database | MySQL |
| Web Server | Apache Tomcat 10.1 |
| Frontend | HTML, CSS, Bootstrap, JavaScript |
| IDE | Eclipse IDE |
| Database Tool | MySQL Workbench |

## Project Structure

The project is organized into Java packages, JSP pages, database scripts, and configuration files.

```text
Eventra/
├── Source/
│   └── main/
│       ├── java/
│       │   ├── dao/
│       │   │   └── UserDAO.java
│       │   ├── model/
│       │   │   ├── Event.java
│       │   │   ├── Registration.java
│       │   │   └── User.java
│       │   ├── servlet/
│       │   │   └── Servlet classes
│       │   └── util/
│       │       ├── DBConnection.java
│       │       └── PasswordUtil.java
│       └── webapp/
│           ├── WEB-INF/
│           ├── index.jsp
│           ├── login.jsp
│           ├── register.jsp
│           ├── events.jsp
│           ├── my-registrations.jsp
│           ├── admin-dashboard.jsp
│           ├── add-event.jsp
│           ├── admin-events.jsp
│           └── admin-bookings.jsp
├── database/
│   └── eventra_db.sql
├── .gitignore
└── README.md
```

*Note: This is a simplified overview. The actual project may contain additional Java classes, JSP pages, configuration files, and supporting libraries.*

## Prerequisites

Install or configure the following before running Eventra:

- Java JDK compatible with Apache Tomcat 10.1
- Eclipse IDE with web development support
- Apache Tomcat 10.1
- MySQL Server 8.0 or a compatible version
- MySQL Workbench (recommended)
- MySQL Connector/J JDBC driver

## Setup and Installation

### 1. Clone the Repository

Open a terminal and run:

```bash
git clone YOUR_GITHUB_REPOSITORY_URL
```

Replace `YOUR_GITHUB_REPOSITORY_URL` with the HTTPS URL of your Eventra repository.

### 2. Import the Project into Eclipse

1. Open Eclipse IDE.
2. Select **File → Import**.
3. Choose **General → Existing Projects into Workspace**.
4. Browse to the cloned Eventra project folder.
5. Select the project and finish the import.
6. Verify that the project is configured to use Apache Tomcat 10.1.

### 3. Set Up the Database

1. Start your MySQL Server.
2. Open MySQL Workbench and connect to your local server.
3. Open the `database/eventra_db.sql` file from the project.
4. Execute the SQL script to create the `eventra_db` database and its required tables.
5. Refresh the Schemas panel and verify that the database and tables have been created.

The main database tables are:

- `users` — stores user details and account roles.
- `events` — stores event details, pricing, venue, date, time, and capacity.
- `registrations` — stores event bookings and registration status.

The SQL script creates the database structure but does not include personal user records.

### 4. Configure Database Environment Variables

Eventra reads its database configuration from environment variables.

| Variable | Purpose | Default or requirement |
|---|---|---|
| `DB_URL` | MySQL JDBC connection URL | Local `eventra_db` URL if unset |
| `DB_USERNAME` | MySQL username | `root` if unset |
| `DB_PASSWORD` | MySQL password | Must be configured |

The default database URL is:

```text
jdbc:mysql://localhost:3306/eventra_db?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true
```

Configure these variables in your local environment or the Tomcat run configuration in Eclipse.

For example, set `DB_PASSWORD` to the password for your local MySQL account. Do not hardcode your actual database password in Java files or commit it to GitHub.

### 5. Configure Apache Tomcat

1. Add Apache Tomcat 10.1 to Eclipse.
2. Associate the Eventra project with the Tomcat server.
3. Verify that the MySQL Connector/J library is available to the application.
4. Check that the database environment variables are configured.
5. Start the Tomcat server.

### 6. Run the Application

Open the following URL in your browser:

```text
http://localhost:8080/Eventra/
```

The context path may differ depending on the project's deployment settings.

### 7. Configure an Administrator Account

Newly registered accounts receive the `USER` role by default.

For local development, you can promote a test account to administrator using MySQL Workbench:

```sql
UPDATE users
SET role = 'ADMIN'
WHERE email = 'your-admin-email@example.com';
```

Replace the example email with the email address of your own test account. Execute this statement only in your local development database, and ensure that only trusted accounts receive the administrator role.

## Password Security

Eventra uses PBKDF2 with HMAC-SHA256 to hash passwords before storing them in the database.

- Passwords are not stored in their original form for new registrations.
- Password verification uses the stored hash, salt, and iteration count.
- Existing legacy plain-text passwords are upgraded to hashes after successful login.
- Password hashes are not retained in the user's session after login.

For production use, review the authentication flow, password migration strategy, authorization checks, session management, and deployment configuration before exposing the application publicly.

## Future Improvements

- Email verification and password reset functionality
- Event search and category filters
- Automated booking confirmation and notifications
- Improved form validation and error handling
- Additional accessibility and responsive UI improvements
- Deployment to a suitable hosting platform
- Automated tests for registration, login, booking, and administrative operations

## Learning Outcomes

This project provides practical experience with:

- Java web application development
- Servlets and JSP
- JDBC and MySQL database integration
- CRUD operations
- Session management and authentication
- Role-based access control
- Password hashing
- Event registration and booking workflows

## Author

Developed as an academic web technology mini-project.

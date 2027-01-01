# WebApplicationPractice

A simple Java web application built using **Java Servlets, JSP, JDBC, and PostgreSQL**. The project demonstrates user registration, login authentication, session management, and logout functionality.

## Features

- **User Registration:** New users can register by entering their details.
- **User Login:** Registered users can log in using their email and password.
- **Login Validation:** Displays an error message when invalid credentials are entered.
- **Session Management:** Maintains user sessions after successful login.
- **Welcome Page:** Displays the logged-in user's name.
- **Logout:** Allows users to log out and end their session.
- **Database Connectivity:** Uses JDBC to connect the application to PostgreSQL.
- **Basic Styling:** Uses CSS to style the application pages.

## Technologies Used

| Technology | Purpose |
|---|---|
| Java 25 | Backend programming |
| Jakarta Servlets | Handling HTTP requests |
| JSP | Dynamic web pages |
| JDBC | Database connectivity |
| PostgreSQL 17 | Database |
| HTML | Page structure |
| CSS | Styling |
| Apache Tomcat 11 | Web application server |
| Eclipse IDE | Development environment |

## Project Structure

```text
WebApplicationPractice/
│
├── src/
│   └── main/
│       └── java/
│           ├── basics/
│           │   ├── RegisterServlet.java
│           │   ├── LoginServlet.java
│           │   └── LogoutServlet.java
│           │
│           └── utils/
│               ├── DataStore.java
│               └── Person.java
│
├── WebContent/
│   ├── register.jsp
│   ├── login.jsp
│   ├── welcome.jsp
│   ├── style.css
│   └── WEB-INF/
│
└── README.md

## Screenshots

### 1. Registration Page
![Registration](WebApplicationPractice/screenshots/register.png)

### 2. Login Page
![Login](WebApplicationPractice/screenshots/login.png)

### 3. Invalid Password
![Invalid Password](WebApplicationPractice/screenshots/invalidpassword.png)

### 4. Validation Error
![Validation Error](WebApplicationPractice/screenshots/notmatch.png)

### 5. Welcome Page
![Welcome](WebApplicationPractice/screenshots/welcome.png)
```


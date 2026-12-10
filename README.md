# InternBridge — Internship Registration System

A polished Java web application for an academic **Internship Registration System**. The original project requirements are retained and the presentation layer has been upgraded into a realistic student-facing portal.

## What is included

### Phase 1 — Core Application Setup and Design
- `User.java` identifies the user entity with `username`, `password` and `email`.
- Constructors, getters/setters and methods are implemented.
- Basic validation is performed using Java string handling.

### Phase 2 — Structured Programming and Reliability
- Classes are organized into packages.
- `UserValidator` provides an interface for registration/authentication operations.
- `UserService` implements the interface.
- `InvalidInputException` provides exception handling for invalid input.

### Phase 3 — Web Interface and Client Interaction
- Beautiful responsive registration and login forms using HTML/CSS.
- JavaScript validation checks empty fields and formats.
- Form submission flows to Java Servlets.
- User data is represented as a simple JSON structure in `validation.js` and `User.toJson()`.

### Phase 4 — Server-Side Integration and Execution
- `RegisterServlet` and `LoginServlet` process GET/POST requests.
- Login credentials are validated on the server.
- `HttpSession` tracks the logged-in user.
- `dashboard.jsp` is protected and redirects unauthenticated users to login.
- `LogoutServlet` invalidates the session.
- Students can submit internship applications from the dashboard, with server-side validation and an in-memory application history.
- The application is designed for deployment on Apache Tomcat.

## Realistic application design added

The application now contains:
- InternBridge branding and professional landing page.
- Internship opportunity cards for Software Development, Data Analytics and Digital Marketing.
- Student-friendly registration and login screens.
- Password show/hide control.
- Registration success and logout messages.
- Session-protected student dashboard.
- Application form for the three listed internships, with submission confirmation and application history.
- Profile readiness section.
- Internship opportunity section.
- Student journey / next-step panel.
- Responsive design for desktop, tablet and mobile.
- Clean error/success states.

These are presentation and user-experience additions; the original Java concepts and required phase contents remain intact.

## Technology
- Java
- Servlets
- JSP
- HTML5
- CSS3
- JavaScript
- JSON
- Apache Tomcat 9+
- No external database required; registered users are stored in-memory in `UserService`.

## Run in VS Code / Tomcat 9

1. Install JDK 8 or newer and Apache Tomcat 9.
2. Open this project in VS Code.
3. Compile the Java files against Tomcat's `servlet-api.jar`:

Windows PowerShell example:
```powershell
cd InternshipRegistrationSystem
javac -cp "C:\path\to\apache-tomcat-9\lib\servlet-api.jar" -d WebContent\WEB-INF\classes `
src\com\internship\model\User.java `
src\com\internship\model\InternshipApplication.java `
src\com\internship\exception\InvalidInputException.java `
src\com\internship\service\UserValidator.java `
src\com\internship\service\UserService.java `
src\com\internship\service\ApplicationService.java `
src\com\internship\servlet\RegisterServlet.java `
src\com\internship\servlet\LoginServlet.java `
src\com\internship\servlet\LogoutServlet.java `
src\com\internship\servlet\ApplicationServlet.java
```

4. Copy the `WebContent` folder into Tomcat's `webapps` directory and rename the deployed folder to `internbridge`.

5. Start Tomcat using `startup.bat`.

6. Open:
`http://localhost:8080/internbridge/`

## Demo flow for review

**Home → Create Account → Login → Dashboard → Apply → ApplicationServlet validation → submission confirmation → Logout**

## Important note

This academic version intentionally uses in-memory collections instead of a database, matching the original project. User accounts and internship applications are cleared when the server restarts.

### Tomcat 10 note
Tomcat 10+ uses `jakarta.servlet` instead of `javax.servlet`. For the simplest setup with this project, use **Tomcat 9**.

# CRSS Web – Course Registration & Scheduling System

**Full-stack web application** for CCS 3201 Software Engineering Principles.

**Live Deployment (Railway):** https://nschool-system-production.up.railway.app

Built with:
- **Java 17** + **Spring Boot 3** (`3.2.5`)
- **Spring Security** (role-based login)
- **Spring Data JPA** + **H2** in-memory database
- **Thymeleaf** templates
- **HTML5 / CSS3** modern responsive UI
- **Docker** (multi-stage Maven + Eclipse Temurin 17 JRE Alpine image)

---

## Group Members
| Name | Registration |
|------|--------------|
| Sammy Harrison Libendi | CT204/124346/25 |
| Joseph Omondi Ougo | CT204/125695/25 |
| Jackson Gitahi | CT204/124271/25 |
| Derick Abade Okeyo | CT204/124348/25 |
| Linus Ayieko Omwoyo | CT204/124352/25 |

---

## Features

### Student
- Login & personal dashboard
- View available courses with seats, lecturers, prerequisites
- Register for multiple courses (checks capacity, prerequisites, timetable clashes, credit limits)
- View weekly timetable
- Drop courses

### Lecturer
- View assigned courses
- View student lists per course
- View personal teaching timetable

### Time Tabler
- View master timetable (visible to all roles)
- Create, edit and clear schedule slots (day / time / room)
- Automatic room and lecturer clash detection

### Chairman of Department (CoD)
- Dashboard with statistics
- Add new courses
- Assign lecturers to courses
- Generate clash-free class schedule automatically
- View all enrolments
- Set student credit limits
- Assign or remove the **Time Tabler** role

---

## Requirements
- **Java 17** or later
- **Maven 3.6+** (or use the included Maven Wrapper `./mvnw` / `mvnw.cmd`)
- **Docker** (optional, for containerized builds)

---

## How to Run Locally

### Option 1 – Windows Launcher
- Double-click **`Start-System.bat`** (builds the JAR if missing, starts the server on port `8082`, and opens the browser), or
- Open **`Start-System.hta`** (desktop GUI launcher) / **`Start-Launcher.html`** (browser status dashboard with quick demo links).

### Option 2 – Maven / Maven Wrapper (recommended)
```bash
./mvnw spring-boot:run
```
(Or `mvn spring-boot:run` if Maven is installed globally; on Windows use `.\mvnw.cmd spring-boot:run`.)

Then open: **http://localhost:8082**

### Option 3 – Visual Studio Code / IntelliJ IDEA
1. Open the project folder as the workspace/project.
2. Wait for Maven dependencies to resolve.
3. Run `CrssApplication.java` (in VS Code, select **Run CRSS Web (Java 17)** and press **F5**).
4. Open **http://localhost:8082**.

### Option 4 – Build & Run Executable JAR
```bash
./mvnw clean package
java -jar target/crss-web-1.0.0.jar
```

---

## Cloud Deployment (Docker & Railway)

This application is a Java / Spring Boot server app and is configured for container/JVM hosting (such as **Railway** or **Render**) rather than static hosts like Netlify.

- **`Dockerfile`**: Multi-stage build (`maven:3.9-eclipse-temurin-17-alpine` → `eclipse-temurin:17-jre-alpine` running as non-root `appuser`). Mirrors dependencies through Maven Central (`https://repo.maven.apache.org/maven2`) during Docker builds for fast cloud builds while keeping `pom.xml` intact.
- **`.dockerignore` / `.railwayignore`**: Excludes `.git/`, `target/`, `.vscode/`, and Windows launcher files from build/upload contexts.
- **`src/main/resources/application.properties`**:
  - `server.port=${PORT:8082}` binds to the platform-injected `$PORT` in production and defaults to `8082` locally.
  - `server.forward-headers-strategy=framework` ensures Spring Boot and Spring Security honor reverse-proxy `X-Forwarded-*` headers over HTTPS.

### Deploy / Redeploy to Railway
```bash
railway up -y
```
Live URL: **https://nschool-system-production.up.railway.app**

### Run Locally with Docker
```bash
docker build -t crss-web .
docker run -p 8082:8082 crss-web
```

---

## Demo Accounts

| Role        | Username | Password |
|-------------|----------|----------|
| Student     | STU001   | stu123   |
| Student     | STU002   | stu123   |
| Lecturer    | LEC001   | lec123   |
| Lecturer    | LEC002   | lec123   |
| CoD         | COD001   | cod123   |
| Time Tabler | TT001    | tt123    |

---

## Suggested Demo Flow

1. **Login as COD001**
   - Go to Manage Courses → assign lecturers if needed
   - Go to **Staff / Time Tabler** → confirm TT001 is Time Tabler (or assign a lecturer)

2. **Login as TT001** (Time Tabler)
   - Open **Create / Edit Schedules**
   - Set or change day, time and room for any course
   - View **Master Timetable** – this is what everyone sees

3. **Login as STU001**
   - Register for courses → View personal timetable (uses the master schedule)

4. **Login as LEC001**
   - View teaching timetable and student lists

---

## Project Structure
```text
nschool-system/
├── pom.xml
├── mvnw / mvnw.cmd
├── Dockerfile
├── .dockerignore
├── .railwayignore
├── README.md
├── Start-Launcher.html
├── Start-System.bat
├── Start-System.hta
└── src/main/
    ├── java/com/spas/crss/
    │   ├── CrssApplication.java
    │   ├── config/          (SecurityConfig + DataSeeder)
    │   ├── controller/      (Auth, Student, Lecturer, CoD, TimeTabler)
    │   ├── model/           (User, Course, Registration, Schedule)
    │   ├── repository/      (JPA repositories)
    │   └── service/         (Registration + Schedule logic)
    └── resources/
        ├── application.properties
        ├── static/css/style.css
        └── templates/       (login, fragments, cod, lecturer, student, timetabler)
```

---

## Notes
- Database is **in-memory (H2)** (`jdbc:h2:mem:crssdb`, `create-drop`) – data resets whenever the app or container restarts/redeploys.
- H2 console is available at `/h2-console` (locally: http://localhost:8082/h2-console; JDBC URL: `jdbc:h2:mem:crssdb`, user: `sa`, password: empty).
- Schedule generator uses a greedy algorithm that respects room and lecturer availability.

# event-planning-staff-management-mvc-java

Java MVC-based staff account module for an online event planning website. The app manages staff members, their roles, assigned tasks, contact details, and availability through JSP pages, servlets, and a MySQL database.

## Features

- Add staff members
- View all staff members
- Update staff records
- Delete staff records
- Search staff records in the list view

## Tech Stack

- Java Servlet API
- JSP
- JSTL
- MySQL
- Apache Tomcat 9
- Eclipse Dynamic Web Project structure

## Project Structure

- `src/main/java/StaffPackage` - model, controller, database helper, and servlets
- `src/main/webapp` - JSP pages, CSS, JavaScript, and images

## Main Screens

- `adminDashboard.jsp` - admin dashboard
- `insert.jsp` - add staff form
- `DisplayStaff.jsp` - staff list view
- `Update.jsp` - update staff form
- `done.jsp` - success page
- `wrong.jsp` - error page

## Screenshots

<table>
    <tr>
        <td align="center"><img src="screenshots/dashboard.png" alt="Dashboard" width="420" /></td>
        <td align="center"><img src="screenshots/staff-list.png" alt="Staff list" width="420" /></td>
    </tr>
</table>

## Database Setup

The application connects to a local MySQL database named `staffmembers`.

Update the credentials in `src/main/java/StaffPackage/DBconnecting.java` to match your local MySQL setup.

Example table structure:

```sql
CREATE DATABASE staffmembers;

USE staffmembers;

CREATE TABLE staff (
    staffId INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    role VARCHAR(255) NOT NULL,
    assignedTask VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    contactNumber VARCHAR(50) NOT NULL,
    availability VARCHAR(100) NOT NULL
);
```

## How to Run

1. Import the project into Eclipse as an existing dynamic web project.
2. Make sure Apache Tomcat 9 is configured in Eclipse.
3. Add the project to the Tomcat server and start it.
4. Create the `staffmembers` database and `staff` table in MySQL.
5. Update the MySQL username and password in `DBconnecting.java`.
6. Open the application in the browser.

Common entry points:

- `http://localhost:8090/Event/adminDashboard.jsp`
- `http://localhost:8090/Event/staffGetAllServelet`

## Notes

- This repository contains application code only. Do not commit local server metadata, generated build output, or private database credentials.
- If you plan to publish the project publicly, replace any real sample data with dummy data first.
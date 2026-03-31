# Job Management System

A full-stack Java EE web application that connects job seekers 
with administrators, built with Servlets, JSP and MySQL.

## 🚀 Features

### 👤 Candidate
- Register and login securely
- Browse available job listings
- Submit job applications directly through the platform

### 🛡️ Admin
- Login to a dedicated admin panel
- Create, update and delete job listings
- View and manage all submitted applications

## 🛠️ Built With
- Java EE (Servlets)
- JSP (JavaServer Pages)
- HTML/CSS
- MySQL
- Apache Tomcat
- Maven

## 🏗️ Architecture
- MVC architecture (Model → View → Controller)
- Servlet-based request handling
- JSP for dynamic page rendering
- JDBC for database operations

## ⚙️ How to Run
1. Clone the repository
2. Configure your database in db.properties or 
   web.xml:
```properties
db.url=jdbc:mysql://localhost:3306/jobmanagement
db.username=your_db_username
db.password=your_db_password
Deploy to Apache Tomcat (v9 or higher)
Access at:
http://localhost:8080/yourprojectname
 Author

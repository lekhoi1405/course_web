# 🎓 CourseWeb - Online Learning & E-commerce Platform

![Java](https://img.shields.io/badge/Java-Spring_Boot-brightgreen?style=flat-square&logo=spring)
![Spring MVC](https://img.shields.io/badge/Architecture-Spring_MVC-blue?style=flat-square)
![MySQL](https://img.shields.io/badge/Database-MySQL-orange?style=flat-square&logo=mysql)
![JSP](https://img.shields.io/badge/Frontend-JSP_%26_Bootstrap-purple?style=flat-square)

## 📖 Introduction
CourseWeb is a fullstack web application that combines the functionalities of an E-learning platform and an E-commerce store. 
It allows administrators to publish and manage online courses, while students can purchase, apply discounts, and study directly on the platform.
The project is built with a robust **3-Layer Architecture** and secure access control.

## ✨ Key Features

### 🛒 E-commerce & Checkout
* **Course Purchasing:** Complete shopping cart and checkout flow for students to buy courses.
* **Dynamic Discounts:** Custom business logic to validate, calculate, and apply promotional discount codes to the final order price.

### 📚 E-learning & Content Delivery
* **Course Management:** Dedicated admin modules to create, update, and publish course materials.
* **Interactive Learning:** A clean, responsive UI for students to access and study their enrolled courses.

### 🛡️ User Administration & Security
* **Role-Based Access Control (RBAC):** Strict resource protection using Spring Security. Only enrolled students can access study materials, and only admins can modify courses.
* **Account Moderation:** Admin dashboard feature to monitor users and Ban/Unban accounts to enforce platform policies.

## 🗂️ Project Structure (MVC Architecture)
```text
src/main/java/com/courseweb/
├── config/       # Spring Security & Web MVC configurations
├── controller/   # Web controllers routing HTTP requests to JSP views
├── model/        # Database Entities (Course, User, Order, Discount, etc.)
├── repository/   # Spring Data JPA interfaces for database operations
└── service/      # Core business logic (Checkout, Discount calculation, User moderation)
```
Setup & Installation
1. Prerequisites
  JDK 17 or higher installed.
  MySQL Server running.
2. Database Configuration
Create a new MySQL database named courseweb_db.
Update your src/main/resources/application.properties file with your database credentials:
  spring.datasource.url=jdbc:mysql://localhost:3306/courseweb
  spring.datasource.username=your_username
  spring.datasource.password=your_password
3. Run the Application
Run the main application class. The web application will be accessible at:
http://localhost:8080

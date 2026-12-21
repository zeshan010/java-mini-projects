# 01 - Configuring Hibernate for Web Applications

## 📌 Project Overview

This project demonstrates how to configure and integrate **Hibernate ORM** into a Java Web Application using **Jakarta Persistence (JPA)**.

The main objective is to initialize Hibernate automatically when the web application starts and properly shut it down when the application stops.

Hibernate configuration and lifecycle management are handled using a `ServletContextListener`, ensuring that the `EntityManagerFactory` is created once during application startup and closed during application shutdown.

## 🛠️ Technologies Used

- **Java 21**
- **Jakarta Servlet API 6.1**
- **Hibernate ORM 7.4.17.Final**
- **Jakarta Persistence API 3.2**
- **MySQL 8.0**
- **MySQL Connector/J 9.5.0**
- **Apache Tomcat 11**
- **Maven**
- **Eclipse IDE**

## 📂 Project Structure

```text
01-Configuring-Hibernate-For-WebApps/
│
├── src/
│   └── main/
│       ├── java/
│       │   └── com/
│       │       └── spi/
│       │           ├── entity/
│       │           │   └── User.java
│       │           │
│       │           └── util/
│       │               ├── HibernateUtil.java
│       │               └── AppContextListener.java
│       │
│       ├── resources/
│       │   └── META-INF/
│       │       └── persistence.xml
│       │
│       └── webapp/
│           └── WEB-INF/
│               └── web.xml
│
├── pom.xml
└── README.md
```

## ⚙️ Configuration Details

### 1. Maven Dependencies

The project uses Maven to manage its dependencies, including:

- Hibernate Core
- Jakarta Persistence API
- Jakarta Servlet API
- MySQL Connector/J

### 2. Hibernate Configuration

Hibernate is configured using the `persistence.xml` file located at:

`src/main/resources/META-INF/persistence.xml`

The configuration includes:

- Persistence unit name: `myConfig`
- Hibernate as the JPA provider
- MySQL database connection settings
- Automatic schema updates using `hibernate.hbm2ddl.auto=update`
- SQL query logging

### 3. HibernateUtil

The `HibernateUtil` class manages the `EntityManagerFactory` lifecycle.

It provides three main methods:

- `init()` – Creates the `EntityManagerFactory`.
- `getEntityManagerFactory()` – Provides access to the initialized factory.
- `shutdown()` – Closes the factory and releases Hibernate resources.

### 4. AppContextListener

The `AppContextListener` implements `ServletContextListener` to manage Hibernate automatically.

**Application startup:**

The `contextInitialized()` method initializes Hibernate when the web application starts.

**Application shutdown:**

The `contextDestroyed()` method closes the `EntityManagerFactory` when the web application stops.

### 5. User Entity

The `User` entity represents a database table named `tblUser`.

It uses JPA annotations such as:

- `@Entity`
- `@Table`
- `@Id`
- `@GeneratedValue`

## 🚀 How to Run the Project

### Prerequisites

Make sure you have installed:

1. JDK 21
2. Apache Maven
3. MySQL Server
4. Apache Tomcat 11
5. Eclipse IDE (or another Java IDE)

### Step 1: Clone the Repository

```bash
git clone https://github.com/zeshan010/java-mini-projects.git
```

### Step 2: Import the Project

Import `01-Configuring-Hibernate-For-WebApps` into Eclipse as an existing Maven project.

### Step 3: Configure MySQL

Create a MySQL database:

```sql
CREATE DATABASE mydb;
```

Update the database connection details in `persistence.xml` according to your local MySQL configuration.

### Step 4: Build the Project

Run:

```bash
mvn clean package
```

### Step 5: Deploy on Tomcat

Deploy the generated WAR file to Apache Tomcat 11 and start the server.

## ✅ Expected Application Lifecycle

When the application starts, Hibernate initializes automatically:

```text
APPLICATION INITIALIZATION STARTED
Hibernate ORM core version 7.4.17.Final
EntityManagerFactory created successfully
APPLICATION STARTED, HIBERNATE INITIALIZED
```

When the application stops, Hibernate shuts down:

```text
APPLICATION SHUTDOWN CALLBACK RECEIVED
EntityManagerFactory Terminated
APPLICATION STOPPED, HIBERNATE TERMINATED
```

## 🎯 Learning Outcomes

Through this project, you will learn:

- How to integrate Hibernate into a Java Web Application.
- How to configure Hibernate using JPA and `persistence.xml`.
- How to connect Hibernate with a MySQL database.
- How to manage `EntityManagerFactory` programmatically.
- How to use `ServletContextListener` for application lifecycle management.
- How to initialize and shut down Hibernate resources automatically.

## 👨‍💻 Author

**Zeeshan**

GitHub: [@zeshan010](https://github.com/zeshan010)

---

⭐ If you find this project helpful, feel free to explore the other projects in this repository.

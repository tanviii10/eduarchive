# 📚 EduArchive – Previous Year Paper Portal

EduArchive is a **Spring Boot + JSP + MySQL** web application designed to help students easily access **previous year exam papers**.
It provides a clean and functional interface for students to log in, browse their branch/semester subjects, and View papers.
Admins can upload new papers, manage subjects, and maintain the archive.

---

## 🚀 Features

### 👩‍🎓 Student Module

* Student **login** using student number & password.
* View available **subjects** by branch & semester.
* Browse **exam papers (PDFs)**.
* Papers are categorized by:

  * **Type** → MSE, MSIE, ESE

---

### 🛠 Admin Module

* Admin login with full access.
* Upload new **exam papers (PDFs)**.
* Manage subjects (add/remove subjects).
* View list of uploaded papers.
* Maintain archive by **branch/semester/year/type**.

---

### 📂 File Handling

* Papers are uploaded and stored in a **dedicated server folder** 
* Papers are served directly from server → ensuring secure & easy access.

---

## 🏗 Tech Stack

* **Backend**: Spring Boot (Java 21)
* **Frontend**: JSP + JSTL + Bootstrap
* **Database**: MySQL (with JPA/Hibernate)
* **Build Tool**: Maven
* **Server**: Embedded Tomcat (default port 8080)

---
## ⚡ How It Works

1. **Student Login** → Selects branch/year/semester → Views subjects → Downloads papers.
2. **Admin Login** → Uploads PDFs → Assigns them to subject, type, and year.
3. Papers are stored in `C:\folder` and linked in the DB.
4. Students click **View PDF** → Paper opens in browser.

---

## 👩‍💻 Author

Developed by **Tanvi Jagtap** ✨

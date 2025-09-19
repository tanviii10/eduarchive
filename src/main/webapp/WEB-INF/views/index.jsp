<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>EduArchive – Previous Year Paper Portal</title>
    
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
        }
        .navbar-brand {
            font-size: 1.8rem;
            font-weight: bold;
            color: white;
        }
        .hero-section {
            background: linear-gradient(to right, #004e92, #000428);
            color: white;
            padding: 80px 20px;
            text-align: center;
        }
        .hero-section h1 {
            font-size: 3rem;
            font-weight: bold;
        }
        .hero-section p {
            font-size: 1.2rem;
            margin-top: 15px;
        }
        .login-buttons .btn {
            margin: 10px;
            padding: 12px 25px;
            font-size: 1.1rem;
        }
        .info-section {
            padding: 50px 20px;
        }
        .info-box {
            background: #f9f9f9;
            border-radius: 15px;
            padding: 25px;
            box-shadow: 0 0 10px rgba(0,0,0,0.05);
        }
        footer {
            background-color: #f1f1f1;
            padding: 20px 10px;
            text-align: center;
        }
    </style>
</head>
<body>

    <!-- NAVBAR -->
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark px-3">
        <a class="navbar-brand d-flex align-items-center" href="#">
            <i class="bi bi-journal-bookmark-fill me-2"></i> EduArchive
        </a>
    </nav>

    <!-- HERO SECTION -->
    <section class="hero-section">
        <div class="container">
            <h1>Welcome to EduArchive</h1>
            <p>Your trusted portal to access semester-wise previous year exam papers.</p>
            <div class="login-buttons mt-4">
                <a href="/student-login" class="btn btn-light text-dark shadow"><i class="bi bi-person-circle me-2"></i>Student Login</a>
                <a href="/admin-login" class="btn btn-outline-light"><i class="bi bi-lock-fill me-2"></i>Admin Login</a>
            </div>
        </div>
    </section>

    <!-- INFO SECTION -->
    <section class="info-section">
        <div class="container">
            <div class="row text-center mb-5">
                <h2>What EduArchive Offers</h2>
                <p class="text-muted">Smart, easy and semester-wise access to all your academic past papers.</p>
            </div>
            <div class="row g-4">
                <div class="col-md-4">
                    <div class="info-box h-100 text-center">
                        <h4><i class="bi bi-file-earmark-pdf-fill me-2 text-danger"></i>Access Past Papers</h4>
                        <p>Log in using your Student Number and Semester to view and download PDF papers by subject.</p>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="info-box h-100 text-center">
                        <h4><i class="bi bi-shield-lock-fill me-2 text-primary"></i>Secure Login</h4>
                        <p>Students use only their credentials. Simple and secure access to resources.</p>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="info-box h-100 text-center">
                        <h4><i class="bi bi-upload me-2 text-success"></i>Admin Upload</h4>
                        <p>Admins can upload exam PDFs easily, manage subjects and papers semester-wise through a secure panel.</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- FOOTER -->
    <footer>
        <p>&copy; 2025 EduArchive. Designed for academic success. All rights reserved.</p>
    </footer>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

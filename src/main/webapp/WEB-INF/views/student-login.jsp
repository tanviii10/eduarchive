<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Student Login | EduArchive</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet"/>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet"/>
  <style>
    body {
      background: linear-gradient(to right, #000428, #004e92);
      font-family: 'Segoe UI', sans-serif;
      color: white;
    }
    .login-card {
      background: #ffffff;
      border-radius: 15px;
      padding: 30px;
      max-width: 400px;
      margin: 80px auto;
      box-shadow: 0 8px 25px rgba(0, 0, 0, 0.2);
      color: #000;
    }
    .login-card h3 {
      font-weight: bold;
    }
    .form-control:focus {
      box-shadow: none;
      border-color: #004e92;
    }
  </style>
</head>
<body>

  <div class="container">
    <div class="login-card text-center">
      <div class="mb-4">
        <i class="bi bi-person-circle" style="font-size: 3rem; color: #004e92;"></i>
        <h3 class="mt-2">Student Login</h3>
        <p class="text-muted">Access your semester papers</p>
      </div>
      <form action="/student/login" method="post">
  <div class="mb-3 text-start">
    <label class="form-label">Student Number</label>
    <input type="text" class="form-control" name="studentnumber" required>
  </div>
  <div class="mb-3 text-start">
    <label class="form-label">Password</label>
    <input type="password" class="form-control" name="password" required>
  </div>
  <div class="d-grid">
    <button class="btn btn-primary" type="submit">Login</button>
  </div>
</form>
    </div>
  </div>

</body>
</html>

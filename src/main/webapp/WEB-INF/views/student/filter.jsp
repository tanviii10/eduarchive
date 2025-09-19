<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Student Dashboard | EduArchive</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet"/>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet"/>
  <style>
    body {
      background: #f2f6fc;
      font-family: 'Segoe UI', sans-serif;
    }
    .dashboard-header {
      background: linear-gradient(to right, #004e92, #000428);
      color: white;
      padding: 30px;
      text-align: center;
    }
    .filter-card {
      background: white;
      border-radius: 15px;
      padding: 30px;
      max-width: 700px;
      margin: 40px auto;
      box-shadow: 0 8px 25px rgba(0, 0, 0, 0.08);
    }
    .form-label {
      font-weight: 500;
    }
    .btn-primary {
      background-color: #004e92;
      border: none;
    }
    .btn-primary:hover {
      background-color: #00336b;
    }
  </style>
</head>
<body>

  <!-- HEADER -->
  <div class="dashboard-header">
    <h2>Welcome to EduArchive</h2>
    <p>Select your academic info to explore available subjects & papers</p>
  </div>

  <!-- FILTER FORM -->
  <div class="filter-card">
    <form action="${pageContext.request.contextPath}/student/filter" method="post">
      <div class="row mb-4">
        <div class="col-md-4">
          <label for="branch" class="form-label">Branch</label>
          <select class="form-select" name="branch" id="branch" required>
            <option value="" selected disabled>Select Branch</option>
            <option value="CSE">Computer Science</option>
            <option value="IT">Information Technology</option>
            <option value="ECE">Electronics & Communication</option>
            <option value="ME">Mechanical</option>
            <option value="CE">Civil</option>
          </select>
        </div>
        <div class="col-md-4">
          <label for="year" class="form-label">Year</label>
          <select class="form-select" name="year" id="year" required>
            <option value="" selected disabled>Select Year</option>
            <option value="1">First Year</option>
            <option value="2">Second Year</option>
            <option value="3">Third Year</option>
            <option value="4">Fourth Year</option>
          </select>
        </div>
        <div class="col-md-4">
          <label for="semester" class="form-label">Semester</label>
          <select class="form-select" name="semester" id="semester" required>
            <option value="" selected disabled>Select Semester</option>
            <option value="1">Sem 1</option>
            <option value="2">Sem 2</option>
            <option value="3">Sem 3</option>
            <option value="4">Sem 4</option>
            <option value="5">Sem 5</option>
            <option value="6">Sem 6</option>
            <option value="7">Sem 7</option>
            <option value="8">Sem 8</option>
          </select>
        </div>
      </div>
      <div class="d-grid">
        <button class="btn btn-primary btn-lg" type="submit">
          <i class="bi bi-funnel-fill me-2"></i> Show Subjects
        </button>
      </div>
    </form>
  </div>

</body>
</html>

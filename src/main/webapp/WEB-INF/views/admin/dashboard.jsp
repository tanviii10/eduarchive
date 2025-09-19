<%@ page language="java" contentType="text/html; charset=UTF-8"  
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Admin Dashboard | EduArchive</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet"/>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet"/>
  <style>
    body { background-color: #f8f9fa; font-family: 'Segoe UI', sans-serif; }
    .header { background: linear-gradient(to right, #3c1053, #ad5389); color: white; padding: 30px; text-align: center; }
    .section-title { margin-top: 40px; margin-bottom: 20px; }
    .form-card { background: white; padding: 25px; border-radius: 15px; box-shadow: 0 5px 15px rgba(0,0,0,0.1); }
    .btn-purple { background-color: #ad5389; border: none; }
    .btn-purple:hover { background-color: #8a3b6b; }
  </style>
</head>
<body>

<!-- HEADER -->
<div class="header">
    <h2>Admin Dashboard</h2>
    <p>Upload and manage previous year papers</p>
</div>

<div class="container mt-4">

    <!-- UPLOAD FORM -->
    <div class="form-card">
        <h4 class="section-title"><i class="bi bi-upload me-2"></i>Upload Paper</h4>

        <c:if test="${not empty error}">
            <div class="alert alert-danger">${error}</div>
        </c:if>
        <c:if test="${not empty success}">
            <div class="alert alert-success">${success}</div>
        </c:if>

        <form action="/admin/upload" method="post" enctype="multipart/form-data">
            <div class="row g-3">
                <div class="col-md-3">
                    <label class="form-label">Branch</label>
                    <select class="form-select" name="branch" required>
                        <option value="" disabled selected>Select Branch</option>
                        <option value="CSE">Computer Science Engineering</option>
                        <option value="IT">Information Technology</option>
                        <option value="ENTC">Electronics & Telecommunication</option>
                        <option value="ME">Mechanical Engineering</option>
                        <option value="CE">Civil Engineering</option>
                    </select>
                </div>
                <div class="col-md-2">
                    <label class="form-label">Semester</label>
                    <select class="form-select" name="semester" required>
                        <option value="" disabled selected>Select</option>
                        <option>1</option>
                        <option>2</option>
                        <option>3</option>
                        <option>4</option>
                        <option>5</option>
                        <option>6</option>
                        <option>7</option>
                        <option>8</option>
                    </select>
                </div>
                <div class="col-md-4">
                    <label class="form-label">Subject Name</label>
                    <input type="text" class="form-control" name="subjectName" placeholder="Enter subject" required/>
                </div>
                <div class="col-md-2">
                    <label class="form-label">Paper Type</label>
                    <select class="form-select" name="papertype" required>
                        <option value="" disabled selected>Select Type</option>
                        <option value="MSE">MSE</option>
                        <option value="MSIE">MSIE</option>
                        <option value="ESE">ESE</option>
                    </select>
                </div>
                <div class="col-md-1">
                    <label class="form-label">Year</label>
                    <input type="number" class="form-control" name="year" min="2000" max="2100" required/>
                </div>
                <div class="col-md-5">
                    <label class="form-label">Upload PDF</label>
                    <input type="file" class="form-control" name="file" accept=".pdf" required />
                </div>
                <div class="col-md-4 d-flex align-items-end">
                    <button type="submit" class="btn btn-purple w-100"><i class="bi bi-upload me-2"></i>Upload Paper</button>
                </div>
            </div>
        </form>
    </div>

    <!-- VIEW UPLOADED PAPERS -->
    <div class="form-card mt-5">
        <h4 class="section-title"><i class="bi bi-folder-check me-2"></i>Uploaded Papers</h4>
        <div class="table-responsive">
            <table class="table table-bordered table-hover align-middle">
                <thead class="table-light">
                    <tr>
                        <th>#</th>
                        <th>Branch</th>
                        <th>Semester</th>
                        <th>Subject</th>
                        <th>Type</th>
                        <th>Year</th>
                        <th>File</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="paper" items="${papers}" varStatus="status">
                        <tr>
                            <td>${status.index + 1}</td>
                            <td>${paper.subject.branch}</td>
                            <td>${paper.subject.semester}</td>
                            <td>${paper.subject.name}</td>
                            <td>${paper.type}</td>
                            <td>${paper.year}</td>
                            <td>
                                <a href="/admin/view/${paper.filename}" target="_blank">
                                    <i class="bi bi-file-earmark-pdf-fill text-danger"></i> View
                                </a>
                            </td>
                            <td>
                                <form action="/admin/delete/${paper.id}" method="post" onsubmit="return confirm('Are you sure to delete this paper?');">
                                    <button type="submit" class="btn btn-sm btn-outline-danger">
                                        <i class="bi bi-trash"></i>
                                    </button>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty papers}">
                        <tr>
                            <td colspan="8" class="text-center">No papers uploaded yet.</td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
        </div>
    </div>

</div>

</body>
</html>

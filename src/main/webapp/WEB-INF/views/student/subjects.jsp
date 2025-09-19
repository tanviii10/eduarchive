<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Subjects | EduArchive</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet"/>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet"/>
  <style>
    body {
      background-color: #f8f9fa;
      font-family: 'Segoe UI', sans-serif;
    }
    .header {
      background: linear-gradient(to right, #004e92, #000428);
      color: white;
      padding: 30px;
      text-align: center;
    }
    .card {
      border-radius: 12px;
    }
    .pdf-icon {
      font-size: 1.3rem;
    }
    .pdf-icon.disabled {
      color: #aaa;
      cursor: not-allowed;
    }
  </style>
</head>
<body>

  <!-- HEADER -->
  <div class="header">
    <h2>Subject List</h2>
    <p class="text-light">Branch: ${branch} | Semester: ${semester}</p>
  </div>

  <!-- SUBJECTS TABLE -->
  <div class="container mt-4">
    <div class="card shadow p-4">
      <h4 class="mb-4">Click to view your exam papers</h4>
      <div class="table-responsive">
        <table class="table table-bordered align-middle">
    <thead class="table-light">
        <tr>
            <th>Subject Name</th>
            <th>MSE</th>
            <th>MSIE</th>
            <th>ESE</th>
        </tr>
    </thead>
    <tbody>
        <c:forEach var="subject" items="${subjects}">
            <tr>
                <td>${subject.name}</td>

                <!-- MSE -->
                <td>
                    <c:choose>
                        <c:when test="${subjectPapersMap[subject.id]['MSE'] != null}">
                            <a href="/student/view/${subjectPapersMap[subject.id]['MSE'].filename}" target="_blank">
                                <i class="bi bi-file-earmark-pdf-fill pdf-icon text-danger"></i>
                            </a>
                        </c:when>
                        <c:otherwise>
                            <i class="bi bi-file-earmark-pdf-fill pdf-icon disabled" title="Not Uploaded"></i>
                        </c:otherwise>
                    </c:choose>
                </td>

                <!-- MSIE -->
                <td>
                    <c:choose>
                        <c:when test="${subjectPapersMap[subject.id]['MSIE'] != null}">
                            <a href="/student/view/${subjectPapersMap[subject.id]['MSIE'].filename}" target="_blank">
                                <i class="bi bi-file-earmark-pdf-fill pdf-icon text-danger"></i>
                            </a>
                        </c:when>
                        <c:otherwise>
                            <i class="bi bi-file-earmark-pdf-fill pdf-icon disabled" title="Not Uploaded"></i>
                        </c:otherwise>
                    </c:choose>
                </td>

                <!-- ESE -->
                <td>
                    <c:choose>
                        <c:when test="${subjectPapersMap[subject.id]['ESE'] != null}">
                            <a href="/student/view/${subjectPapersMap[subject.id]['ESE'].filename}" target="_blank">
                                <i class="bi bi-file-earmark-pdf-fill pdf-icon text-danger"></i>
                            </a>
                        </c:when>
                        <c:otherwise>
                            <i class="bi bi-file-earmark-pdf-fill pdf-icon disabled" title="Not Uploaded"></i>
                        </c:otherwise>
                    </c:choose>
                </td>
            </tr>
        </c:forEach>
    </tbody>
</table>
           
</div>
</div>
</div>

</body>
</html>

<%@ page import="java.sql.*, java.util.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    String jdbcURL = "jdbc:oracle:thin:@localhost:1521:xe";
    String jdbcUser = "learning_management";
    String jdbcPass = "learning_management";

    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    List<Map<String, String>> materials = new ArrayList<>();

    try {
        Class.forName("oracle.jdbc.driver.OracleDriver");
        conn = DriverManager.getConnection(jdbcURL, jdbcUser, jdbcPass);

        String studentEmail = (String) session.getAttribute("email");

        if (studentEmail == null) {
            out.println("<h3 style='color:red; text-align:center;'>Please login to view tasks.</h3>");
            return;
        }

        String sql =
            "SELECT m.coursename, m.mentorname, m.tasktitle, m.taskdesc, m.tasklink " +
            "FROM task_table m " +
            "JOIN course_booking e ON m.coursename = e.selected_course " +
            "WHERE e.email = ?";

        ps = conn.prepareStatement(sql);
        ps.setString(1, studentEmail);

        rs = ps.executeQuery();

        while (rs.next()) {
            Map<String, String> mat = new HashMap<>();
            mat.put("courseName", rs.getString("coursename"));
            mat.put("mentorName", rs.getString("mentorname"));
            mat.put("title", rs.getString("tasktitle"));
            mat.put("desc", rs.getString("taskdesc"));
            mat.put("link", rs.getString("tasklink"));
            materials.add(mat);
        }

    } catch (Exception e) {
        out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
    } finally {
        if (rs != null) try { rs.close(); } catch(Exception e) {}
        if (ps != null) try { ps.close(); } catch(Exception e) {}
        if (conn != null) try { conn.close(); } catch(Exception e) {}
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Your Tasks</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
    body {
        background: #f8f9fa;
    }
    .navbar {
        box-shadow: 0 2px 6px rgba(0,0,0,0.2);
    }
    .task-card {
        transition: transform .2s;
    }
    .task-card:hover {
        transform: translateY(-4px);
    }
</style>

</head>
<body>

<!-- NAVBAR -->
<nav class="navbar navbar-expand-lg navbar-dark bg-danger">
    <div class="container">
        <a class="navbar-brand fw-bold" href="#">LMS Student Panel</a>

        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item">
                    <a class="nav-link" href="<%= request.getContextPath() %>/HTML/student.html">Back</a>
                </li>

                <li class="nav-item">
                    <a class="nav-link" href="<%= request.getContextPath() %>/LogoutServlet">Logout</a>
                </li>
            </ul>
        </div>
    </div>
</nav>

<!-- CARD VIEW CONTENT -->
<div class="container mt-5">
    <h2 class="text-center fw-bold mb-4">Your Tasks</h2>

    <div class="row">
        <%
            if (materials.isEmpty()) {
        %>
            <div class="col-12 text-center">
                <p class="text-danger fw-bold">No tasks found.</p>
            </div>
        <%
            } else {
                for (Map<String, String> m : materials) {
        %>

        <div class="col-md-4 mb-4">
            <div class="card task-card shadow-sm border-0">
                <div class="card-body">
                    <h5 class="card-title text-danger"><%= m.get("title") %></h5>
                    <p><strong>Course:</strong> <%= m.get("courseName") %></p>
                    <p><strong>Mentor:</strong> <%= m.get("mentorName") %></p>
                    <p><strong>Description:</strong> <%= m.get("desc") %></p>

                    <a href="<%= m.get("link") %>" target="_blank" class="btn btn-primary btn-sm w-100 mb-2">View Task</a>

                    <form action="submit-task.html" method="GET">
                        <input type="hidden" name="tasktitle" value="<%= m.get("title") %>">
                        <button type="submit" class="btn btn-success btn-sm w-100">Submit Task</button>
                    </form>
                </div>
            </div>
        </div>

        <%
                }
            }
        %>
    </div>
</div>

<!-- FOOTER -->
<footer class="bg-dark text-white p-4 mt-5">
    <div class="container text-center">
        <p class="mb-1">Email: abc@gmail.com | +91 123456789 | Hyderabad, Telangana</p>
        <p class="mb-0">&copy; 2025 LMS Portal. All Rights Reserved.</p>
    </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>

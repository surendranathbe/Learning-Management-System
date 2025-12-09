<%@ page import="java.sql.*, java.util.*"%>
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
        out.println("<h3 style='color:red; text-align:center;'>Please login to view materials.</h3>");
        return;
    }

    String sql = "SELECT m.mentorname, m.coursename, m.material_title, m.material_desc, m.material_link "
            + "FROM material_table m "
            + "JOIN course_booking e ON TRIM(LOWER(m.coursename)) = TRIM(LOWER(e.selected_course)) "
            + "WHERE TRIM(LOWER(e.email)) = LOWER(?)";

    ps = conn.prepareStatement(sql);
    ps.setString(1, studentEmail);

    rs = ps.executeQuery();

    while (rs.next()) {
        Map<String, String> mat = new HashMap<>();
        mat.put("mentorName", rs.getString("mentorname"));
        mat.put("courseName", rs.getString("coursename"));
        mat.put("title", rs.getString("material_title"));
        mat.put("desc", rs.getString("material_desc"));
        mat.put("link", rs.getString("material_link"));
        materials.add(mat);
    }

} catch (Exception e) {
    out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
} finally {
    if (rs != null) try { rs.close(); } catch (Exception e) {}
    if (ps != null) try { ps.close(); } catch (Exception e) {}
    if (conn != null) try { conn.close(); } catch (Exception e) {}
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Materials</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />

<style>
    body {
        background: #f8f9fa;
    }
    .page-title {
        color: #dc3545;
        font-weight: 800;
        text-align: center;
        margin: 30px 0;
    }
    .material-card {
        border-radius: 12px;
        transition: .3s ease;
        border: none;
        box-shadow: 0 4px 12px rgba(0,0,0,0.15);
    }
    .material-card:hover {
        transform: translateY(-6px);
        box-shadow: 0 6px 16px rgba(0,0,0,0.25);
    }
    .material-link {
        background: #0d6efd;
        color: white;
        padding: 6px 12px;
        border-radius: 6px;
        text-decoration: none;
    }
    .material-link:hover {
        background: #003cba;
    }
</style>
</head>

<body>

<!-- NAVBAR -->
<nav class="navbar navbar-expand-lg navbar-dark bg-danger shadow">
    <div class="container">
        <a class="navbar-brand fw-bold" href="#">LMS Student Panel</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse"
            data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto">

                <li class="nav-item">
                    <a class="nav-link" href="<%=request.getContextPath()%>/HTML/student.html">Back</a>
                </li>

            </ul>
        </div>
    </div>
</nav>

<!-- PAGE TITLE -->
<h2 class="page-title">Your Enrolled Course Materials</h2>

<!-- CARD SECTION -->
<div class="container">
    <div class="row">

        <%
        if (materials.isEmpty()) {
        %>
            <h4 class="text-center text-danger">No materials found.</h4>
        <% 
        } else {
            for (Map<String, String> m : materials) {
        %>

        <div class="col-md-4 mb-4">
            <div class="card material-card">
                <div class="card-body">
                    <h5 class="card-title text-danger fw-bold"><%= m.get("title") %></h5>

                    <p class="mb-1"><strong>Course:</strong> <%= m.get("courseName") %></p>
                    <p class="mb-1"><strong>Mentor:</strong> <%= m.get("mentorName") %></p>
                    <p><strong>Description:</strong> <%= m.get("desc") %></p>

                    <a href="<%= m.get("link") %>" target="_blank" class="btn btn-primary w-100">
                        View Material
                    </a>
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

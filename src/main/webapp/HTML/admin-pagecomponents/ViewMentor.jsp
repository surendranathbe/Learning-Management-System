<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>all mentors</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>

    <!-- 🔹 Navbar (copied from Admin Dashboard) -->
    <nav class="navbar navbar-expand-lg navbar-dark bg-danger">
        <div class="container">
            <a class="navbar-brand" href="../index.html">LMS Portal</a>
            <button class="navbar-toggler" type="button"
                data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>

            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item"><a class="nav-link active" href="../index.html">Home</a></li>
                    <li class="nav-item">
                        <a id="adminEmail" class="nav-link text-warning"></a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <!-- 🔹 Main content -->
    <div class="container mt-5">
        <h2 class="text-center text-primary fw-bold mb-4">TOTAL MENTORS</h2>

        <div class="table-responsive">
            <table class="table table-bordered table-striped table-hover text-center align-middle shadow-sm">
                <thead class="table-danger">
                    <tr>
                        <th>Username</th>
                        <th>Email</th>
                        <th>User Pass</th>
                        <th>Role</th>
                        <th>Status</th>
                        <th>course name</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        Connection con = null;
                        PreparedStatement ps = null;
                        ResultSet rs = null;

                        try {
                            Class.forName("oracle.jdbc.driver.OracleDriver");
                            con = DriverManager.getConnection(
                                "jdbc:oracle:thin:@localhost:1521:xe",
                                "learning_management",
                                "learning_management"
                            );

                            String query =
                            	    "SELECT u.username, u.email, u.password, u.role, u.status, c.coursename " +
                            	    "FROM user_login u " +
                            	    "LEFT JOIN course_table c ON LOWER(u.username) = LOWER(c.mentorname) " +
                            	    "WHERE u.role = 'Mentor'";

                            ps = con.prepareStatement(query);
                            rs = ps.executeQuery();

                            boolean found = false;
                            while (rs.next()) {
                                found = true;
                    %>
                                <tr>
                                    <td><%= rs.getString("username") %></td>
                                    <td><%= rs.getString("email") %></td>
                                    <td><%= rs.getString("password") %></td>
                                    <td><%= rs.getString("role") %></td>
                                    <td><%= rs.getString("status") %></td>
                                    <td><%= rs.getString("coursename") %></td>
                                </tr>
                    <%
                            }
                            if (!found) {
                    %>
                                <tr>
                                    <td colspan="5" class="text-danger fw-bold">No mentor records found</td>
                                </tr>
                    <%
                            }
                        } catch (Exception e) {
                            out.println("<tr><td colspan='5' class='text-danger'>Error: " + e.getMessage() + "</td></tr>");
                        } finally {
                            try { if (rs != null) rs.close(); } catch (Exception e) {}
                            try { if (ps != null) ps.close(); } catch (Exception e) {}
                            try { if (con != null) con.close(); } catch (Exception e) {}
                        }
                    %>
                </tbody>
            </table>
        </div>
    </div>

    <!-- 🔹 Footer (copied from Admin Dashboard) -->
    <footer class="bg-dark text-white p-4 mt-5">
        <div class="container">
            <div class="row">
                <div class="col-md-6 d-flex flex-column justify-content-center">
                    <h5>LMS Portal</h5>
                    <p class="mb-1">📧 Email: abc@gmail.com</p>
                    <p class="mb-1">📞 Mobile: +91 123456789</p>
                    <p class="mb-1">📍 Location: Hyderabad, Telangana</p>
                </div>
                <div class="col-md-6 d-flex justify-content-center">
                    <iframe
                        src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3806.475627502734!2d78.47444197475335!3d17.38504410618198!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x3bcb975e38d19163%3A0xf3e094d53295d85b!2sHyderabad%2C%20Telangana!5e0!3m2!1sen!2sin!4v1698400000000"
                        width="100%" height="200" style="border: 0; border-radius: 10px;"
                        allowfullscreen="" loading="lazy"></iframe>
                </div>
            </div>
            <p class="text-center mt-3 mb-0">&copy; 2025 LMS Portal. All Rights Reserved.</p>
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

    <!-- Optional: display admin email dynamically -->
    <script>
        const params = new URLSearchParams(window.location.search);
        const email = params.get("email");
        if (email) {
            document.getElementById("adminEmail").textContent = "Admin: " + email;
        }
    </script>

</body>
</html>

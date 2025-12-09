<%@ page import="java.sql.*, java.util.*" %>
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

        // ✔ Get logged-in student email
        String studentEmail = (String) session.getAttribute("studentEmail");

        // ✔ Correct Java condition
        if (studentEmail == null) {
            out.println("<h3 style='color:red; text-align:center;'>Please login to view materials.</h3>");
            return;
        }

        // ✔ Fetch materials for enrolled courses
        String sql =
            "SELECT m.mentorname, m.coursename, m.material_title, m.material_desc, m.material_link " +
            "FROM MATERIAL_TABLE m " +
            "JOIN ENROLL_TABLE e ON m.coursename = e.coursename " +
            "WHERE e.email = ?";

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
        if (rs != null) try { rs.close(); } catch(Exception e) {}
        if (ps != null) try { ps.close(); } catch(Exception e) {}
        if (conn != null) try { conn.close(); } catch(Exception e) {}
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Materials</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body>

<div class="container mt-5">
    <h2 class="text-center fw-bold mb-4">Your Enrolled Course Materials</h2>

    <table class="table table-striped table-bordered">
        <thead class="table-dark">
            <tr>
                <th>Mentor</th>
                <th>Course</th>
                <th>Title</th>
                <th>Description</th>
                <th>Link</th>
            </tr>
        </thead>
        <tbody>
            <%
                if (materials.isEmpty()) {
            %>
                <tr><td colspan="5" class="text-center">No materials found for your enrolled courses.</td></tr>
            <%
                } else {
                    for (Map<String, String> m : materials) {
            %>
                <tr>
                    <td><%= m.get("mentorName") %></td>
                    <td><%= m.get("courseName") %></td>
                    <td><%= m.get("title") %></td>
                    <td><%= m.get("desc") %></td>
                    <td><a href="<%= m.get("link") %>" target="_blank">View</a></td>
                </tr>
            <%
                    }
                }
            %>
        </tbody>
    </table>
</div>

</body>
</html>

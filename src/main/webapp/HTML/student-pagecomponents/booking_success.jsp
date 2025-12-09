<%@ page import="java.net.URLDecoder" %>
<%
    String course = request.getParameter("course");
    String mentor = request.getParameter("mentor");

    if (course != null) {
        course = URLDecoder.decode(course, "UTF-8");
    }
    if (mentor != null) {
        mentor = URLDecoder.decode(mentor, "UTF-8");
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <title>Booking Successful</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body class="bg-light d-flex flex-column min-vh-100">
    <div class="container text-center mt-5">
        <h2 class="text-success">✅ Course booked successfully!</h2>
        <p>You have successfully enrolled in <strong><%= course %></strong> by <strong><%= mentor %></strong>.</p>
        <form action="course_materials.jsp" method="get" class="mt-4">
            <input type="hidden" name="course" value="<%= course %>" />
            <input type="hidden" name="mentor" value="<%= mentor %>" />
            <button type="submit" class="btn btn-primary btn-lg">View Materials</button>
        </form>
    </div>
</body>
</html>

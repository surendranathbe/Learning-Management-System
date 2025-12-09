<%@ page import="java.sql.*, java.util.*, com.lms.studentpage.packages.Course" %>
<%@ page import="java.net.URLEncoder" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Available Courses</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

  <style>
    .course-card {
      border-radius: 10px;
      box-shadow: 0px 0px 8px #ccc;
      transition: transform 0.2s;
    }
    .course-card:hover {
      transform: translateY(-5px);
    }
    .course-img {
      width: 100%;
      height: 180px;
      object-fit: cover;
      border-top-left-radius: 10px;
      border-top-right-radius: 10px;
    }
  </style>
</head>
<body class="bg-light">

  <!-- ✅ Navbar -->
  <nav class="navbar navbar-expand-lg navbar-dark bg-danger">
    <div class="container">
      <a class="navbar-brand fw-bold" href="#">LMS Mentor Panel</a>
      <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
        <span class="navbar-toggler-icon"></span>
      </button>
      <div class="collapse navbar-collapse" id="navbarNav">
        <ul class="navbar-nav ms-auto">
          <li class="nav-item">
            <a class="nav-link" href="<%= request.getContextPath() %>/HTML/student.html">Back</a>
          </li>
        </ul>
      </div>
    </div>
  </nav>

  <!-- ✅ Fetch Courses from Database -->
  <%
    ArrayList<Course> list = new ArrayList<>();

    try {
        Class.forName("oracle.jdbc.driver.OracleDriver");
        Connection con = DriverManager.getConnection(
            "jdbc:oracle:thin:@localhost:1521:xe", 
            "LEARNING_MANAGEMENT", 
            "learning_management"
        );

        PreparedStatement ps = con.prepareStatement("SELECT * FROM COURSE_TABLE");
        ResultSet rs = ps.executeQuery();

        while (rs.next()) {
            Course c = new Course();
            c.setCourseName(rs.getString("COURSENAME"));
            c.setDescription(rs.getString("DESCRIPTION"));
            c.setMentorName(rs.getString("MENTORNAME"));
            c.setPrice(rs.getDouble("PRICE"));
            c.setThumbnail(rs.getString("THUMBNAIL"));
            list.add(c);
        }

        rs.close();
        ps.close();
        con.close();
    } catch (Exception e) {
        out.println("<p style='color:red;'>Database Error: " + e.getMessage() + "</p>");
    }
  %>

  <!-- ✅ Course Display Section -->
  <div class="container mt-5">
    <h2 class="text-center text-warning fw-bold mb-4">Available Courses</h2>

    <div class="row">
      <%
        if (list != null && !list.isEmpty()) {
            for (Course c : list) {
                String encodedCourseName = URLEncoder.encode(c.getCourseName(), "UTF-8");
                String encodedMentorName = URLEncoder.encode(c.getMentorName(), "UTF-8");
      %>

      <div class="col-md-4 mb-4">
        <div class="card course-card">
          <img src="<%=request.getContextPath()%>/images/<%=c.getThumbnail()%>" 
               class="course-img" 
               alt="Course Image"
               onerror="this.onerror=null;this.src='<%=request.getContextPath()%>/images/default-course.jpg';">
          <div class="card-body">
            <h5 class="card-title"><%= c.getCourseName() %></h5>
            <p class="text-muted"><%= c.getDescription() %></p>
            <p><strong>Mentor:</strong> <%= c.getMentorName() %></p>
            <p><strong>Price:</strong> <%= c.getPrice() %></p>
            <div class="d-flex justify-content-between">
              <!-- ✅ Modified Enroll Button (Now sends mentor & course) -->
              <a href="<%=request.getContextPath()%>/HTML/student-pagecomponents/Coursebooking.html?course=<%= encodedCourseName %>&mentor=<%= encodedMentorName %>" 
                 class="btn btn-success">Enroll</a>

              
            </div>
          </div>
        </div>
      </div>

      <%
            }
        } else {
      %>
      <p class="text-center text-danger">No courses available.</p>
      <%
        }
      %>
    </div>
  </div>

  <!-- ✅ Footer -->
  <footer class="bg-dark text-white p-4 mt-5">
    <div class="container text-center">
      <p class="mb-1"> Email: abc@gmail.com |  +91 123456789 |Hyderabad, Telangana</p>
      <p class="mb-0">&copy; 2025 LMS Portal. All Rights Reserved.</p>
    </div>
  </footer>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>view course register page</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">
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
					<li class="nav-item"><a class="nav-link active"
						href="../index.html">Home</a></li>
					<li class="nav-item"><a id="adminEmail"
						class="nav-link text-warning"></a></li>
				</ul>
			</div>
		</div>
	</nav>

	<div class="container mt-5">
		<h2 class="text-center text-primary fw-bold mb-4">course register</h2>

		<div class="table-responsive">
			<table
				class="table table-bordered table-striped table-hover text-center align-middle shadow-sm">
				<thread class="table-danger">
				<tr>
					<th>course name</th>
					<th>mentor name</th>
					<th>student name</th>
					<th>Email</th>
					<th>moible number</th>
					<th>payment</th>
				</tr>
				</thread>
				<tbody>
					<%
                     Connection con = null;
                     PreparedStatement pstmt = null;
                     ResultSet rs = null;
                     
                     try {
                    	   Class.forName("oracle.jdbc.driver.OracleDriver");
                    	   con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","learning_management","learning_management");
                    	   
                    	   String query = "select * from course_booking";
                    	   pstmt = con.prepareStatement(query);
                    	   rs = pstmt.executeQuery();
                    	   
                    	   boolean found = false;
                    	   while(rs.next()) {
                    		   found = true;
                  %>
					<tr>
						<td><%= rs.getString("selected_course") %></td>
						<td><%= rs.getString("mentorname") %></td>
						<td><%= rs.getString("student_name") %></td>
						<td><%= rs.getString("Email") %></td>
						<td><%= rs.getString("moible_number") %></td>
						<td><%= rs.getString("payment") %></td>
					</tr>
					<%
					}
                    	   if(!found) {
                    	   %>
					<tr>
						<td colspan="5" class="text-danger fw-bold">no data is found</td>
					</tr>
					<%
					} 
                     } catch (Exception e) {
                         out.println("<tr><td colspan='5' class='text-danger'>Error: " + e.getMessage() + "</td></tr>");
                     } finally {
                         try { if (rs != null) rs.close(); } catch (Exception e) {}
                         try { if (pstmt != null) pstmt.close(); } catch (Exception e) {}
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
			<p class="text-center mt-3 mb-0">&copy; 2025 LMS Portal. All
				Rights Reserved.</p>
		</div>
	</footer>

</body>
</html>
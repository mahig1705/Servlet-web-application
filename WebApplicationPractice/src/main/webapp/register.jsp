<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Register here</title>
<link rel="stylesheet" href="style.css">
</head>

<body>
	<div class="container">
		<h2>Register</h2>
		<%
		String error = (String) request.getAttribute("error");
		if (error != null) {
		%>
		<p style="color: red"><%=error%></p>
		<%
		}
		%>
		<form action="RegisterServlet" method="post">
			<label>Name:</label> <input type="text" name="name" required>
			<br>
			<br> <label>Email:</label> <input type="email" name="email"
				required> <br>
			<br> <label>Password:</label> <input type="password"
				name="password" required> <br>
			<br> <label>Confirm Password:</label> <input type="password"
				name="confirmPassword" required> <br>
			<br>

			<button type="submit">Register</button>
		</form>

		<p>
			Already have an account? <a href="login.jsp">Login</a>
		</p>
	</div>
</body>
</html>
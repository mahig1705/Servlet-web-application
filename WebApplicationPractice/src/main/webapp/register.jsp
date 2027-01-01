<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>

<head>
<meta charset="UTF-8">
<title>Register here</title>
<link rel="stylesheet" href="style.css">

<script>
	function validateRegister(form) {
		var name = form.elements["name"].value.trim();
		var email = form.email.value.trim();
		var password = form.password.value;
		var confirmPassword = form.confirmPassword.value;

		if (name === "") {
			alert("Please enter your name");
			return false;
		}
		if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email)) {
			alert("Please enter a valid email");
			return false;
		}
		if (password.length < 6) {
			alert("Password must be at least 6 characters");
			return false;
		}
		if (password !== confirmPassword) {
			alert("Passwords do not match");
			return false;
		}
		return true;
	}
</script>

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
		<form action="RegisterServlet" method="post"
			onsubmit="return validateRegister(this)">
			<label>Name:</label> <input type="text" name="name" required>
			<br> <br> <label>Email:</label> <input type="email"
				name="email" required> <br> <br> <label>Password:</label>
			<input type="password" name="password" required> <br> <br>
			<label>Confirm Password:</label> <input type="password"
				name="confirmPassword" required> <br> <br>

			<button type="submit">Register</button>
		</form>

		<p>
			Already have an account? <a href="login.jsp">Login</a>
		</p>
	</div>
</body>
</html>
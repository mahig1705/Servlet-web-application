<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>

<head>
<meta charset="UTF-8">
<title>Login Page</title>
<link rel="stylesheet" href="style.css">

<script>
function validateLogin(form) {
    var email = form.email.value.trim();
    var password = form.password.value;

    if (email === "" || password === "") {
        alert("Please enter email and password");
        return false;
    }
    if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email)) {
        alert("Please enter a valid email");
        return false;
    }
    return true;
}
</script>

</head>

<body>

	<div class="container">

		<h2>Login</h2>

		<% if ("1".equals(request.getParameter("error"))) { %>
		<p class="error-message">Invalid email or password!</p>
		<% } %>

		<form action="LoginServlet" method="post"
			onsubmit="return validateLogin(this)">

			<label>Email:</label> <input type="email" name="email" required>

			<br> <br> <label>Password:</label> <input type="password"
				name="password" required> <br> <br>

			<button type="submit">Login</button>

		</form>

		<p>
			New User? <a href="register.jsp">Register here</a>
		</p>

	</div>

</body>
</html>

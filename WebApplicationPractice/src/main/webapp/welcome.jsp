
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%
    String user = (String) session.getAttribute("user");

    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Welcome</title>
<link rel="stylesheet" href="style.css">
</head>

<body>

	<div class="container dashboard">

		<h2>Student Portal</h2>

		<h3>
			Welcome,
			<%= user %>!
		</h3>

		<p>Manage your daily tasks and stay productive.</p>

		<hr>

		<h3>My To-do List</h3>

		<div class="todo-input">
			<input type="text" id="taskInput" placeholder="Enter a new task">
			<button type="button" onclick="addTask()">Add Task</button>
		</div>

		<ul id="taskList"></ul>

		<form action="LogoutServlet" method="post">
			<button type="submit">Logout</button>
		</form>

	</div>

	<script>
        function addTask() {
            let input = document.getElementById("taskInput");
            let task = input.value.trim();

            if (task === "") {
                alert("Please enter a task!");
                return;
            }

            let li = document.createElement("li");

            let checkbox = document.createElement("input");
            checkbox.type = "checkbox";

            let span = document.createElement("span");
            span.textContent = task;

            checkbox.onchange = function() {
                span.style.textDecoration =
                    checkbox.checked ? "line-through" : "none";
            };

            li.appendChild(checkbox);
            li.appendChild(span);

            document.getElementById("taskList").appendChild(li);

            input.value = "";
        }
    </script>

</body>

</html>

package basics;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
/**
 * Servlet implementation class RegisterServlet
 */
@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
	        throws ServletException, IOException {

	    request.getRequestDispatcher("register.jsp").forward(request, response);
	}
    
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String name = request.getParameter("name");
	    String email = request.getParameter("email");
	    String password = request.getParameter("password");
	    String confirmPassword = request.getParameter("confirmPassword");

	    if (!password.equals(confirmPassword)) {
	        request.setAttribute("error", "Passwords do not match!");
	        request.getRequestDispatcher("register.jsp").forward(request, response);
	        return;
	    }
	    
	    try {
	        Class.forName("org.postgresql.Driver");

	        String url = "jdbc:postgresql://localhost:5432/studentdb";

	        try (Connection con = DriverManager.getConnection(
	                url, "postgres", "YOUR_DB_PASSWORD")) {

	            String sql = "INSERT INTO users (name, email, password) VALUES (?, ?, ?)";

	            try (PreparedStatement ps = con.prepareStatement(sql)) {
	                ps.setString(1, name);
	                ps.setString(2, email);
	                ps.setString(3, password);

	                ps.executeUpdate();
	            }
	        }

	        response.sendRedirect("login.jsp?registered=1");

	    } catch (Exception e) {
	        e.printStackTrace();
	        response.getWriter().println("Registration failed!");
	    }
	}
}

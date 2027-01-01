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
import java.sql.ResultSet;
import jakarta.servlet.http.HttpSession;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.getRequestDispatcher("login.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        try {
            Class.forName("org.postgresql.Driver");

            String url = "jdbc:postgresql://localhost:5432/studentdb";

            try (Connection con = DriverManager.getConnection(
                    url, "postgres", "YOUR_DB_PASSWORD")) {

                String sql = "SELECT * FROM users WHERE email = ? AND password = ?";

                try (PreparedStatement ps = con.prepareStatement(sql)) {

                    ps.setString(1, email);
                    ps.setString(2, password);

                    try (ResultSet rs = ps.executeQuery()) {

                        if (rs.next()) {
                            HttpSession session = request.getSession();
                            session.setAttribute("user", rs.getString("name"));
                            session.setAttribute("userId", rs.getInt("id"));

                            response.sendRedirect("welcome.jsp");

                        } else {
                            response.sendRedirect("login.jsp?error=1");
                        }
                    }
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Login failed!");
        }
    }
}
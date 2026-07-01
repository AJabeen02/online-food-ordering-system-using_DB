import java.io.IOException;
import java.sql.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/loginservlet")

public class loginservlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/foodorder",
                "root",
                "Sumaya07@"
            );

            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM users WHERE email=? AND password=?"
            );

            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                // ✅ create session
                HttpSession session = request.getSession();
                session.setAttribute("user_id", rs.getInt("id"));

                response.sendRedirect("menu.jsp");
            } else {
                response.getWriter().println("Invalid Login!");
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}

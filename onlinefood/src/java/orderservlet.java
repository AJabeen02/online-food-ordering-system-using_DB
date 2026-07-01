import java.io.IOException;
import java.sql.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/orderservlet")

public class orderservlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int food_id = Integer.parseInt(request.getParameter("food_id"));
        int quantity = Integer.parseInt(request.getParameter("quantity"));

        HttpSession session = request.getSession();
        int user_id = (int) session.getAttribute("user_id");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/foodorder",
                "root",
                "Sumaya07@"
            );

            // get food price
            PreparedStatement ps1 = con.prepareStatement(
                "SELECT price FROM food WHERE id=?"
            );
            ps1.setInt(1, food_id);

            ResultSet rs = ps1.executeQuery();

            double price = 0;
            if (rs.next()) {
                price = rs.getDouble("price");
            }

            double total = price * quantity;

            // insert order
            PreparedStatement ps2 = con.prepareStatement(
                "INSERT INTO orders(user_id,food_id,quantity,total) VALUES(?,?,?,?)"
            );

            ps2.setInt(1, user_id);
            ps2.setInt(2, food_id);
            ps2.setInt(3, quantity);
            ps2.setDouble(4, total);

            ps2.executeUpdate();

            response.sendRedirect("history.jsp");

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}

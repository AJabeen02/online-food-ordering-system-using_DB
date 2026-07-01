

import java.sql.*;

public class DBconnection {

    public static Connection getConnection() {
        Connection con = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/food_order",
                "root",
                "Sumaya07@"
            );

        } catch(Exception e) {
            e.printStackTrace();
        }

        return con;
    }
}

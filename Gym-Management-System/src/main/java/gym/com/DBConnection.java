package gym.com;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

    public static Connection getCon() {
        try {
            return DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/gymdb?serverTimezone=UTC",
                "root",
                "Swamy@29"
            );
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
}

package gym.com;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class UserDAO {

    // ================= REGISTER USER =================
    public static void register(User u) throws Exception {
        Connection con = DBConnection.getCon();

        PreparedStatement ps = con.prepareStatement(
            "INSERT INTO users(name,email,password,role,plan,expiry) VALUES(?,?,?,?,?,?)"
        );

        ps.setString(1, u.getName());
        ps.setString(2, u.getEmail());
        ps.setString(3, u.getPassword());
        ps.setString(4, "member");
        ps.setString(5, null);
        ps.setDate(6, null);

        ps.executeUpdate();
        con.close();
    }

    // ================= LOGIN USER =================
    public static User login(String email, String password) {
        User u = null;
        try {
            Connection con = DBConnection.getCon();
            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM users WHERE email=? AND password=?"
            );
            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                u = new User();
                u.setId(rs.getInt("id"));
                u.setName(rs.getString("name"));
                u.setEmail(rs.getString("email"));
                u.setRole(rs.getString("role"));
                u.setPlan(rs.getString("plan"));
                u.setExpiry(
                    rs.getDate("expiry") == null ? null : rs.getDate("expiry").toString()
                );
            }
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return u;
    }

    // ================= UPDATE MEMBERSHIP =================
    public static void updateMembership(String email, String plan, Date expiry) {
        try {
            Connection con = DBConnection.getCon();
            PreparedStatement ps = con.prepareStatement(
                "UPDATE users SET plan=?, expiry=? WHERE email=?"
            );
            ps.setString(1, plan);
            ps.setDate(2, expiry);
            ps.setString(3, email);

            ps.executeUpdate();
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // ================= GET ALL USERS (ADMIN) =================
    public static List<User> getAllUsers() {
        List<User> list = new ArrayList<>();
        try {
            Connection con = DBConnection.getCon();
            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM users"
            );
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                User u = new User();
                u.setId(rs.getInt("id"));
                u.setName(rs.getString("name"));
                u.setEmail(rs.getString("email"));
                u.setRole(rs.getString("role"));
                u.setPlan(rs.getString("plan"));
                u.setExpiry(
                    rs.getDate("expiry") == null ? null : rs.getDate("expiry").toString()
                );
                list.add(u);
            }
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
}


package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import model.User;
import util.DBConnection;
import util.PasswordUtil;

public class UserDAO {

    public boolean registerUser(User user) {

        String sql = "INSERT INTO users "
                + "(name, email, password, phone, role) "
                + "VALUES (?, ?, ?, ?, ?)";

        String passwordHash =
                PasswordUtil.hashPassword(user.getPassword());

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, user.getName());
            ps.setString(2, user.getEmail());
            ps.setString(3, passwordHash);
            ps.setString(4, user.getPhone());
            ps.setString(5, "USER");

            int rowsInserted = ps.executeUpdate();

            return rowsInserted > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public User getUserByEmail(String email) {

        String sql = "SELECT * FROM users WHERE email = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, email);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    User user = new User();

                    user.setUserId(rs.getInt("user_id"));
                    user.setName(rs.getString("name"));
                    user.setEmail(rs.getString("email"));
                    user.setPassword(rs.getString("password"));
                    user.setPhone(rs.getString("phone"));
                    user.setRole(rs.getString("role"));

                    return user;
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return null;
    }

    public boolean verifyPasswordAndUpgrade(User user, String password) {

        if (user == null || password == null) {
            return false;
        }

        String storedPassword = user.getPassword();

        if (storedPassword == null) {
            return false;
        }

        boolean passwordMatches;

        if (storedPassword.startsWith("PBKDF2$")) {

            passwordMatches =
                    PasswordUtil.verifyPassword(password, storedPassword);

        } else {

            // Temporary compatibility for accounts created before hashing.
            passwordMatches = storedPassword.equals(password);
        }

        if (!passwordMatches) {
            return false;
        }

        // Upgrade a legacy plain-text password after successful verification.
        if (!storedPassword.startsWith("PBKDF2$")) {

            String newHash = PasswordUtil.hashPassword(password);

            String updateSql =
                    "UPDATE users SET password = ? "
                    + "WHERE user_id = ? AND password = ?";

            try (Connection con = DBConnection.getConnection();
                 PreparedStatement ps = con.prepareStatement(updateSql)) {

                ps.setString(1, newHash);
                ps.setInt(2, user.getUserId());
                ps.setString(3, storedPassword);

                if (ps.executeUpdate() != 1) {
                    return false;
                }

                user.setPassword(newHash);

            } catch (SQLException e) {
                e.printStackTrace();
                return false;
            }
        }

        return true;
    }
}

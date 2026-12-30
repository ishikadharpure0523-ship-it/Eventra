
package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

import model.Registration;
import util.DBConnection;

public class RegistrationDAO {

    // Register a user for an event
    public boolean registerForEvent(int userId, int eventId) {

        String capacitySql =
                "SELECT capacity FROM events WHERE event_id = ?";

        String countSql =
                "SELECT COUNT(*) FROM registrations "
                + "WHERE event_id = ? AND status = 'CONFIRMED'";

        String insertSql =
                "INSERT INTO registrations "
                + "(user_id, event_id, status) "
                + "VALUES (?, ?, 'CONFIRMED')";

        try (Connection connection = DBConnection.getConnection()) {

            connection.setAutoCommit(false);

            try {
                int capacity;

                try (PreparedStatement statement =
                             connection.prepareStatement(capacitySql)) {

                    statement.setInt(1, eventId);

                    try (ResultSet resultSet = statement.executeQuery()) {
                        if (!resultSet.next()) {
                            connection.rollback();
                            return false;
                        }

                        capacity = resultSet.getInt("capacity");
                    }
                }

                int confirmedCount;

                try (PreparedStatement statement =
                             connection.prepareStatement(countSql)) {

                    statement.setInt(1, eventId);

                    try (ResultSet resultSet = statement.executeQuery()) {
                        resultSet.next();
                        confirmedCount = resultSet.getInt(1);
                    }
                }

                if (confirmedCount >= capacity) {
                    connection.rollback();
                    return false;
                }

                try (PreparedStatement statement =
                             connection.prepareStatement(insertSql)) {

                    statement.setInt(1, userId);
                    statement.setInt(2, eventId);

                    int rows = statement.executeUpdate();

                    connection.commit();
                    return rows > 0;
                }

            } catch (SQLException e) {
                connection.rollback();
                e.printStackTrace();
                return false;

            } finally {
                connection.setAutoCommit(true);
            }

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }


    // Retrieve registrations belonging to a particular user
    public List<Registration> getRegistrationsByUser(int userId) {

        List<Registration> registrations = new ArrayList<>();

        String sql =
                "SELECT * FROM registrations "
                + "WHERE user_id = ? "
                + "ORDER BY registration_date DESC";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement =
                     connection.prepareStatement(sql)) {

            statement.setInt(1, userId);

            try (ResultSet resultSet = statement.executeQuery()) {

                while (resultSet.next()) {
                    Registration registration = new Registration();

                    registration.setRegistrationId(
                            resultSet.getInt("registration_id"));

                    registration.setUserId(
                            resultSet.getInt("user_id"));

                    registration.setEventId(
                            resultSet.getInt("event_id"));

                    registration.setRegistrationDate(
                            resultSet.getTimestamp("registration_date"));

                    registration.setStatus(
                            resultSet.getString("status"));

                    registrations.add(registration);
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return registrations;
    }


    // Retrieve all registrations for the administrator
    public List<Registration> getAllRegistrations() {

        List<Registration> registrations = new ArrayList<>();

        String sql =
                "SELECT * FROM registrations "
                + "ORDER BY registration_date DESC";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement =
                     connection.prepareStatement(sql);
             ResultSet resultSet = statement.executeQuery()) {

            while (resultSet.next()) {
                Registration registration = new Registration();

                registration.setRegistrationId(
                        resultSet.getInt("registration_id"));

                registration.setUserId(
                        resultSet.getInt("user_id"));

                registration.setEventId(
                        resultSet.getInt("event_id"));

                registration.setRegistrationDate(
                        resultSet.getTimestamp("registration_date"));

                registration.setStatus(
                        resultSet.getString("status"));

                registrations.add(registration);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return registrations;
    }


    // Cancel a confirmed registration belonging to a user
    public boolean cancelRegistration(int registrationId, int userId) {

        String sql =
                "UPDATE registrations SET status = 'CANCELLED' "
                + "WHERE registration_id = ? "
                + "AND user_id = ? "
                + "AND status = 'CONFIRMED'";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement =
                     connection.prepareStatement(sql)) {

            statement.setInt(1, registrationId);
            statement.setInt(2, userId);

            return statement.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}

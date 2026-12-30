
package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import model.Event;
import util.DBConnection;

public class EventDAO {

    // Retrieve all events from the database
    public List<Event> getAllEvents() {

        List<Event> events = new ArrayList<>();

        String sql = "SELECT * FROM events "
                   + "ORDER BY event_date, event_time";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement =
                     connection.prepareStatement(sql);
             ResultSet resultSet = statement.executeQuery()) {

            while (resultSet.next()) {

                Event event = new Event();

                event.setEventId(resultSet.getInt("event_id"));
                event.setTitle(resultSet.getString("title"));
                event.setDescription(
                        resultSet.getString("description"));
                event.setCategory(resultSet.getString("category"));
                event.setVenue(resultSet.getString("venue"));
                event.setEventDate(resultSet.getDate("event_date"));
                event.setEventTime(resultSet.getTime("event_time"));
                event.setPrice(resultSet.getDouble("price"));
                event.setCapacity(resultSet.getInt("capacity"));
                event.setImageUrl(resultSet.getString("image_url"));
                event.setCreatedBy(resultSet.getInt("created_by"));

                events.add(event);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return events;
    }


    // Retrieve one event using its ID
    public Event getEventById(int eventId) {

        Event event = null;

        String sql = "SELECT * FROM events WHERE event_id = ?";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement =
                     connection.prepareStatement(sql)) {

            statement.setInt(1, eventId);

            try (ResultSet resultSet = statement.executeQuery()) {

                if (resultSet.next()) {

                    event = new Event();

                    event.setEventId(
                            resultSet.getInt("event_id"));
                    event.setTitle(
                            resultSet.getString("title"));
                    event.setDescription(
                            resultSet.getString("description"));
                    event.setCategory(
                            resultSet.getString("category"));
                    event.setVenue(
                            resultSet.getString("venue"));
                    event.setEventDate(
                            resultSet.getDate("event_date"));
                    event.setEventTime(
                            resultSet.getTime("event_time"));
                    event.setPrice(
                            resultSet.getDouble("price"));
                    event.setCapacity(
                            resultSet.getInt("capacity"));
                    event.setImageUrl(
                            resultSet.getString("image_url"));
                    event.setCreatedBy(
                            resultSet.getInt("created_by"));
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return event;
    }


    // Add a new event to the database
    public boolean addEvent(Event event) {

        String sql = "INSERT INTO events "
                   + "(title, description, category, venue, "
                   + "event_date, event_time, price, capacity, "
                   + "image_url, created_by) "
                   + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement =
                     connection.prepareStatement(sql)) {

            statement.setString(1, event.getTitle());
            statement.setString(2, event.getDescription());
            statement.setString(3, event.getCategory());
            statement.setString(4, event.getVenue());
            statement.setDate(5, event.getEventDate());
            statement.setTime(6, event.getEventTime());
            statement.setDouble(7, event.getPrice());
            statement.setInt(8, event.getCapacity());
            statement.setString(9, event.getImageUrl());
            statement.setInt(10, event.getCreatedBy());

            return statement.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}


<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="java.sql.Connection" %>
<%@ page import="java.sql.PreparedStatement" %>
<%@ page import="java.sql.ResultSet" %>
<%@ page import="model.Registration" %>
<%@ page import="util.DBConnection" %>

<%
    Object userId = session.getAttribute("userId");
    Object userRole = session.getAttribute("userRole");

    if (userId == null || !"ADMIN".equals(userRole)) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    List<Registration> registrations =
            (List<Registration>) request.getAttribute("registrations");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Manage Bookings | Eventra</title>

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #f4f6fb;
            color: #222;
        }

        header {
            background: #172554;
            color: white;
            padding: 18px 7%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 12px;
        }

        header h2 {
            margin: 0;
        }

        nav a {
            color: white;
            text-decoration: none;
            margin-left: 18px;
        }

        .container {
            max-width: 1200px;
            margin: 35px auto;
            padding: 0 22px;
        }

        h1 {
            color: #172554;
            margin-bottom: 8px;
        }

        .subtitle {
            color: #666;
            margin-bottom: 25px;
        }

        .table-container {
            overflow-x: auto;
            background: white;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.06);
        }

        table {
            width: 100%;
            min-width: 900px;
            border-collapse: collapse;
        }

        th, td {
            padding: 15px;
            text-align: left;
            border-bottom: 1px solid #e5e7eb;
        }

        th {
            background: #eef2ff;
            color: #172554;
        }

        .status {
            display: inline-block;
            padding: 6px 10px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: bold;
        }

        .confirmed {
            background: #dcfce7;
            color: #166534;
        }

        .cancelled {
            background: #fee2e2;
            color: #991b1b;
        }

        .empty {
            background: white;
            padding: 30px;
            border-radius: 10px;
            text-align: center;
            color: #666;
        }

        footer {
            text-align: center;
            padding: 25px;
            color: #777;
        }
    </style>
</head>

<body>

<header>
    <h2>Eventra Admin</h2>

    <nav>
        <a href="<%= request.getContextPath() %>/admin">Dashboard</a>
        <a href="<%= request.getContextPath() %>/admin-events">Manage Events</a>
        <a href="<%= request.getContextPath() %>/logout">Logout</a>
    </nav>
</header>

<main class="container">

    <h1>Manage Bookings</h1>

    <p class="subtitle">
        View registrations made by users for events on Eventra.
    </p>

    <% if (registrations != null && !registrations.isEmpty()) { %>

        <div class="table-container">
            <table>
                <thead>
                    <tr>
                        <th>Registration ID</th>
                        <th>User Name</th>
                        <th>User Email</th>
                        <th>Event Title</th>
                        <th>Registration Date</th>
                        <th>Status</th>
                    </tr>
                </thead>

                <tbody>
                    <%
                        String sql =
                            "SELECT r.registration_id, u.name, u.email, "
                            + "e.title, r.registration_date, r.status "
                            + "FROM registrations r "
                            + "JOIN users u ON r.user_id = u.user_id "
                            + "JOIN events e ON r.event_id = e.event_id "
                            + "ORDER BY r.registration_date DESC";

                        try (Connection connection =
                                    DBConnection.getConnection();
                             PreparedStatement statement =
                                    connection.prepareStatement(sql);
                             ResultSet resultSet =
                                    statement.executeQuery()) {

                            while (resultSet.next()) {
                                String status =
                                    resultSet.getString("status");
                    %>

                        <tr>
                            <td>
                                <%= resultSet.getInt("registration_id") %>
                            </td>

                            <td>
                                <%= resultSet.getString("name") %>
                            </td>

                            <td>
                                <%= resultSet.getString("email") %>
                            </td>

                            <td>
                                <%= resultSet.getString("title") %>
                            </td>

                            <td>
                                <%= resultSet.getTimestamp("registration_date") %>
                            </td>

                            <td>
                                <span class="status <%= "CONFIRMED".equals(status)
                                    ? "confirmed" : "cancelled" %>">
                                    <%= status %>
                                </span>
                            </td>
                        </tr>

                    <%
                            }
                        } catch (Exception e) {
                            out.println(
                                "<tr><td colspan='6'>"
                                + "Unable to load booking details."
                                + "</td></tr>"
                            );
                            e.printStackTrace();
                        }
                    %>
                </tbody>
            </table>
        </div>

    <% } else { %>

        <div class="empty">
            <h3>No registrations found</h3>
            <p>Bookings will appear here when users register for events.</p>
        </div>

    <% } %>

</main>

<footer>
    Eventra — Booking Management
</footer>

</body>
</html>

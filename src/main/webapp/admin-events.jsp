
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="model.Event" %>

<%
    Object userId = session.getAttribute("userId");
    Object userRole = session.getAttribute("userRole");

    if (userId == null || !"ADMIN".equals(userRole)) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    List<Event> events = (List<Event>) request.getAttribute("events");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Manage Events | Eventra</title>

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
            max-width: 1150px;
            margin: 35px auto;
            padding: 0 22px;
        }

        .heading {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
            margin-bottom: 25px;
        }

        h1 {
            color: #172554;
            margin-bottom: 8px;
        }

        .subtitle {
            color: #666;
        }

        .add-button {
            display: inline-block;
            padding: 12px 18px;
            background: #2563eb;
            color: white;
            text-decoration: none;
            border-radius: 6px;
        }

        .table-container {
            overflow-x: auto;
            background: white;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.06);
        }

        table {
            width: 100%;
            border-collapse: collapse;
            min-width: 850px;
        }

        th, td {
            padding: 15px 13px;
            text-align: left;
            border-bottom: 1px solid #e5e7eb;
        }

        th {
            background: #eef2ff;
            color: #172554;
        }

        tr:last-child td {
            border-bottom: none;
        }

        .empty {
            background: white;
            padding: 30px;
            text-align: center;
            border-radius: 10px;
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
        <a href="<%= request.getContextPath() %>/events">Public Events</a>
        <a href="<%= request.getContextPath() %>/logout">Logout</a>
    </nav>
</header>

<main class="container">

    <div class="heading">
        <div>
            <h1>Manage Events</h1>
            <p class="subtitle">
                View all events currently stored in the database.
            </p>
        </div>

        <a class="add-button"
           href="<%= request.getContextPath() %>/add-event.jsp">
            + Add New Event
        </a>
    </div>

    <% if (events != null && !events.isEmpty()) { %>

        <div class="table-container">
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Event Title</th>
                        <th>Category</th>
                        <th>Venue</th>
                        <th>Date</th>
                        <th>Time</th>
                        <th>Price</th>
                        <th>Capacity</th>
                    </tr>
                </thead>

                <tbody>
                    <% for (Event event : events) { %>
                        <tr>
                            <td><%= event.getEventId() %></td>
                            <td><%= event.getTitle() %></td>
                            <td><%= event.getCategory() == null
                                    ? "—" : event.getCategory() %></td>
                            <td><%= event.getVenue() %></td>
                            <td><%= event.getEventDate() %></td>
                            <td><%= event.getEventTime() %></td>
                            <td>₹<%= String.format("%.2f", event.getPrice()) %></td>
                            <td><%= event.getCapacity() %></td>
                        </tr>
                    <% } %>
                </tbody>
            </table>
        </div>

    <% } else { %>

        <div class="empty">
            <h3>No events found</h3>
            <p>Add an event to see it listed here.</p>
        </div>

    <% } %>

</main>

<footer>
    Eventra — Event Management
</footer>

</body>
</html>

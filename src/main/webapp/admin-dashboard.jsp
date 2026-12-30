
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<%
    Object userId = session.getAttribute("userId");
    Object userRole = session.getAttribute("userRole");

    if (userId == null || !"ADMIN".equals(userRole)) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    String userName = (String) session.getAttribute("userName");
    String eventAdded = request.getParameter("eventAdded");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Admin Dashboard | Eventra</title>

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
            padding: 20px 7%;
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
            max-width: 1100px;
            margin: 35px auto;
            padding: 0 22px;
        }

        .welcome {
            margin-bottom: 30px;
        }

        .welcome h1 {
            color: #172554;
            margin-bottom: 8px;
        }

        .welcome p {
            color: #666;
        }

        .success {
            padding: 14px;
            margin-bottom: 22px;
            border-radius: 7px;
            background: #dcfce7;
            color: #166534;
        }

        .cards {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(230px, 1fr));
            gap: 22px;
        }

        .card {
            background: white;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.06);
        }

        .card h3 {
            margin-top: 0;
            color: #172554;
        }

        .card p {
            color: #666;
            line-height: 1.6;
            min-height: 48px;
        }

        .card a {
            display: inline-block;
            background: #2563eb;
            color: white;
            padding: 11px 16px;
            border-radius: 6px;
            text-decoration: none;
            margin-top: 8px;
        }

        .card a:hover {
            background: #1d4ed8;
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

    <section class="welcome">
        <h1>
            Welcome,
            <%= userName == null ? "Administrator" : userName %>!
        </h1>

        <p>Manage events, registrations, and the Eventra portal from here.</p>
    </section>

    <% if ("success".equals(eventAdded)) { %>
        <div class="success">
            Event added successfully!
        </div>
    <% } %>

    <section class="cards">

        <div class="card">
            <h3>Add New Event</h3>
            <p>Create an event with its date, venue, category, price and capacity.</p>

            <a href="<%= request.getContextPath() %>/add-event.jsp">
                Add Event
            </a>
        </div>

        <div class="card">
            <h3>Manage Events</h3>
            <p>View all events currently stored in the database.</p>

            <a href="<%= request.getContextPath() %>/admin-events">
                Manage Events
            </a>
        </div>

        <div class="card">
            <h3>Manage Bookings</h3>
            <p>View user registrations, event details, booking dates and statuses.</p>

            <a href="<%= request.getContextPath() %>/admin-bookings">
                Manage Bookings
            </a>
        </div>

        <div class="card">
            <h3>Public Event Listings</h3>
            <p>View the event listings available to users on Eventra.</p>

            <a href="<%= request.getContextPath() %>/events">
                View Public Events
            </a>
        </div>

    </section>

</main>

<footer>
    Eventra — Admin Dashboard
</footer>

</body>
</html>

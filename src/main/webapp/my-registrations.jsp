
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="model.Registration" %>
<%@ page import="model.Event" %>
<%@ page import="dao.EventDAO" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Bookings | Eventra</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: Arial, sans-serif;
            background: #f5f7fc;
            color: #252943;
        }

        nav {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
            padding: 20px 7%;
            background: white;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
        }

        .logo {
            color: #5546e8;
            font-size: 26px;
            font-weight: bold;
            text-decoration: none;
        }

        .nav-links {
            display: flex;
            gap: 20px;
            flex-wrap: wrap;
        }

        .nav-links a {
            color: #444861;
            text-decoration: none;
            font-size: 14px;
        }

        .container {
            max-width: 1050px;
            margin: 45px auto;
            padding: 0 22px;
            min-height: 60vh;
        }

        h1 {
            font-size: 32px;
            margin-bottom: 10px;
        }

        .subtitle {
            color: #71768a;
            margin-bottom: 30px;
            line-height: 1.6;
        }

        .booking-card {
            background: white;
            border: 1px solid #e8eaf2;
            border-radius: 12px;
            padding: 24px;
            margin-bottom: 18px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 20px;
            flex-wrap: wrap;
            box-shadow: 0 4px 15px rgba(30, 35, 80, 0.03);
        }

        .booking-info h2 {
            font-size: 21px;
            margin-bottom: 12px;
        }

        .detail {
            color: #656a7d;
            font-size: 14px;
            margin-top: 8px;
            line-height: 1.5;
        }

        .status {
            display: inline-block;
            margin-top: 12px;
            padding: 6px 11px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: bold;
        }

        .confirmed {
            color: #187344;
            background: #e8f7ee;
        }

        .cancelled {
            color: #a52222;
            background: #fff0f0;
        }

        .cancel-button {
            border: none;
            background: #fff0f0;
            color: #b42318;
            padding: 11px 16px;
            border-radius: 7px;
            font-weight: bold;
            cursor: pointer;
        }

        .cancel-button:hover {
            background: #ffe0e0;
        }

        .empty-state {
            background: white;
            padding: 45px 20px;
            text-align: center;
            border-radius: 12px;
            line-height: 1.8;
        }

        .primary-link {
            display: inline-block;
            margin-top: 18px;
            background: #5546e8;
            color: white;
            text-decoration: none;
            padding: 12px 18px;
            border-radius: 7px;
        }

        .message {
            padding: 13px 16px;
            border-radius: 7px;
            margin-bottom: 22px;
        }

        .success {
            background: #e8f7ee;
            color: #176b3a;
        }

        .error {
            background: #fff0f0;
            color: #a52222;
        }

        footer {
            text-align: center;
            padding: 22px;
            color: #777b8e;
            background: white;
            font-size: 13px;
        }

        @media (max-width: 600px) {
            .container {
                margin-top: 30px;
            }

            .booking-card {
                padding: 20px;
            }
        }
    </style>
</head>

<body>

<nav>
    <a href="<%= request.getContextPath() %>/index.jsp"
       class="logo">Eventra</a>

    <div class="nav-links">
        <a href="<%= request.getContextPath() %>/events">Explore Events</a>
        <a href="<%= request.getContextPath() %>/logout">Logout</a>
    </div>
</nav>

<%
    List<Registration> registrations =
            (List<Registration>) request.getAttribute("registrations");

    EventDAO eventDAO = new EventDAO();
%>

<main class="container">

    <h1>My Bookings</h1>

    <p class="subtitle">
        View the events you've registered for and manage your bookings.
    </p>

    <% if ("success".equals(request.getParameter("cancelled"))) { %>
        <div class="message success">
            Your booking has been cancelled successfully.
        </div>
    <% } else if ("failed".equals(request.getParameter("cancelled"))) { %>
        <div class="message error">
            We couldn't cancel that booking. Please try again.
        </div>
    <% } %>

    <% if (registrations != null && !registrations.isEmpty()) { %>

        <% for (Registration registration : registrations) {

            Event event = eventDAO.getEventById(
                    registration.getEventId());

            if (event == null) {
                continue;
            }
        %>

            <article class="booking-card">

                <div class="booking-info">

                    <h2><%= event.getTitle() %></h2>

                    <p class="detail">
                        <strong>Venue:</strong>
                        <%= event.getVenue() %>
                    </p>

                    <p class="detail">
                        <strong>Date:</strong>
                        <%= event.getEventDate() %>
                    </p>

                    <p class="detail">
                        <strong>Time:</strong>
                        <%= event.getEventTime() %>
                    </p>

                    <p class="detail">
                        <strong>Booking date:</strong>
                        <%= registration.getRegistrationDate() %>
                    </p>

                    <% if ("CONFIRMED".equals(registration.getStatus())) { %>
                        <span class="status confirmed">CONFIRMED</span>
                    <% } else { %>
                        <span class="status cancelled">CANCELLED</span>
                    <% } %>

                </div>

                <% if ("CONFIRMED".equals(registration.getStatus())) { %>

                    <form action="<%= request.getContextPath() %>/cancel-booking"
                          method="post"
                          onsubmit="return confirm('Are you sure you want to cancel this booking?');">

                        <input type="hidden"
                               name="registrationId"
                               value="<%= registration.getRegistrationId() %>">

                        <button type="submit" class="cancel-button">
                            Cancel Booking
                        </button>

                    </form>

                <% } %>

            </article>

        <% } %>

    <% } else { %>

        <div class="empty-state">
            <h2>No bookings yet</h2>

            <p>
                You haven't registered for any events.
                Explore the available events to find something you like.
            </p>

            <a href="<%= request.getContextPath() %>/events"
               class="primary-link">
                Explore Events
            </a>
        </div>

    <% } %>

</main>

<footer>
    &copy; 2026 Eventra. All rights reserved.
</footer>

</body>
</html>

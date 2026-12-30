
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="model.Event" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Explore Events | Eventra</title>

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
            gap: 16px;
            padding: 20px 7%;
            background: white;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
        }

        .logo {
            font-size: 27px;
            font-weight: bold;
            color: #5546e8;
            text-decoration: none;
        }

        .nav-links {
            display: flex;
            align-items: center;
            flex-wrap: wrap;
            gap: 20px;
        }

        .nav-links a {
            text-decoration: none;
            color: #444861;
            font-size: 14px;
            font-weight: 600;
        }

        .nav-links .highlight {
            background: #5546e8;
            color: white;
            padding: 10px 15px;
            border-radius: 7px;
        }

        .hero {
            padding: 55px 7% 40px;
            background: linear-gradient(135deg, #eef0ff, #f9faff);
        }

        .hero p {
            color: #5546e8;
            font-weight: bold;
            margin-bottom: 12px;
        }

        .hero h1 {
            font-size: clamp(32px, 4vw, 46px);
            margin-bottom: 14px;
        }

        .hero .description {
            color: #686d80;
            line-height: 1.7;
            max-width: 650px;
            font-weight: normal;
        }

        .container {
            padding: 35px 7% 60px;
        }

        .section-heading {
            margin-bottom: 25px;
            font-size: 25px;
        }

        .event-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
            gap: 24px;
        }

        .event-card {
            background: white;
            border: 1px solid #e9eaf2;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 5px 18px rgba(30, 35, 80, 0.04);
            transition: transform 0.2s, box-shadow 0.2s;
        }

        .event-card:hover {
            transform: translateY(-4px);
            box-shadow: 0 10px 25px rgba(30, 35, 80, 0.09);
        }

        .event-banner {
            height: 125px;
            display: flex;
            justify-content: center;
            align-items: center;
            background: linear-gradient(135deg, #5546e8, #8a7df5);
            color: white;
            font-size: 21px;
            font-weight: bold;
            text-align: center;
            padding: 15px;
        }

        .event-content {
            padding: 22px;
        }

        .category {
            display: inline-block;
            background: #efedff;
            color: #5546e8;
            padding: 6px 10px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: bold;
            margin-bottom: 14px;
        }

        .event-content h3 {
            font-size: 20px;
            margin-bottom: 12px;
            overflow-wrap: anywhere;
        }

        .event-description {
            color: #686d80;
            font-size: 14px;
            line-height: 1.6;
            margin-bottom: 18px;
            overflow-wrap: anywhere;
        }

        .event-detail {
            color: #555a70;
            font-size: 14px;
            margin-bottom: 10px;
            line-height: 1.5;
        }

        .event-footer {
            border-top: 1px solid #ececf3;
            padding-top: 17px;
            margin-top: 18px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 10px;
            flex-wrap: wrap;
        }

        .price {
            font-size: 18px;
            font-weight: bold;
            color: #252943;
        }

        .book-button {
            display: inline-block;
            border: none;
            background: #5546e8;
            color: white;
            text-decoration: none;
            padding: 10px 15px;
            border-radius: 7px;
            font-size: 13px;
            font-weight: bold;
            cursor: pointer;
        }

        .book-button:hover {
            background: #4335cc;
        }

        .message {
            padding: 14px 17px;
            border-radius: 8px;
            margin-bottom: 25px;
            line-height: 1.5;
        }

        .success {
            background: #e8f7ee;
            color: #176b3a;
        }

        .error {
            background: #fff0f0;
            color: #a52222;
        }

        .empty-state {
            background: white;
            border-radius: 12px;
            padding: 45px 20px;
            text-align: center;
            color: #686d80;
            line-height: 1.7;
        }

        footer {
            text-align: center;
            padding: 22px;
            background: white;
            color: #777b8e;
            font-size: 13px;
        }

        @media (max-width: 600px) {
            nav {
                padding: 18px 5%;
            }

            .hero {
                padding: 40px 5%;
            }

            .container {
                padding: 30px 5% 45px;
            }
        }
    </style>
</head>

<body>

<%
    List<Event> events =
            (List<Event>) request.getAttribute("events");

    Object sessionUserId = session.getAttribute("userId");
    boolean loggedIn = sessionUserId != null;

    String userRole = (String) session.getAttribute("userRole");
%>

<nav>
    <a href="<%= request.getContextPath() %>/index.jsp"
       class="logo">Eventra</a>

    <div class="nav-links">
        <a href="<%= request.getContextPath() %>/index.jsp">Home</a>
        <a href="<%= request.getContextPath() %>/events">Explore Events</a>

        <% if (loggedIn) { %>

            <a href="<%= request.getContextPath() %>/my-registrations">
                My Bookings
            </a>

            <% if ("ADMIN".equals(userRole)) { %>
                <a href="<%= request.getContextPath() %>/admin">
                    Admin Dashboard
                </a>
            <% } %>

            <a href="<%= request.getContextPath() %>/logout"
               class="highlight">Logout</a>

        <% } else { %>

            <a href="<%= request.getContextPath() %>/login.jsp">Login</a>

            <a href="<%= request.getContextPath() %>/register.jsp"
               class="highlight">Register</a>

        <% } %>
    </div>
</nav>

<section class="hero">
    <p>DISCOVER SOMETHING NEW</p>

    <h1>Explore Events</h1>

    <div class="description">
        From technology and workshops to cultural experiences,
        find your next favourite event and reserve your place with Eventra.
    </div>
</section>

<main class="container">

    <% if ("success".equals(request.getParameter("booking"))) { %>

        <div class="message success">
            Your booking was successful!
            You can view it under My Bookings.
        </div>

    <% } else if ("failed".equals(request.getParameter("booking"))) { %>

        <div class="message error">
            Booking could not be completed. The event may be full,
            already booked by you, or unavailable.
        </div>

    <% } else if ("invalid".equals(request.getParameter("booking"))) { %>

        <div class="message error">
            Invalid event selection. Please select an event and try again.
        </div>

    <% } %>

    <h2 class="section-heading">Upcoming Events</h2>

    <% if (events != null && !events.isEmpty()) { %>

        <div class="event-grid">

            <% for (Event event : events) { %>

                <article class="event-card">

                    <div class="event-banner">
                        <%= event.getTitle() %>
                    </div>

                    <div class="event-content">

                        <span class="category">
                            <%= event.getCategory() %>
                        </span>

                        <h3><%= event.getTitle() %></h3>

                        <p class="event-description">
                            <%= event.getDescription() %>
                        </p>

                        <p class="event-detail">
                            <strong>Venue:</strong>
                            <%= event.getVenue() %>
                        </p>

                        <p class="event-detail">
                            <strong>Date:</strong>
                            <%= event.getEventDate() %>
                        </p>

                        <p class="event-detail">
                            <strong>Time:</strong>
                            <%= event.getEventTime() %>
                        </p>

                        <div class="event-footer">

                            <span class="price">
                                <% if (event.getPrice() == 0) { %>
                                    Free
                                <% } else { %>
                                    &#8377; <%= event.getPrice() %>
                                <% } %>
                            </span>

                            <% if (loggedIn) { %>

                                <form action="<%= request.getContextPath() %>/book-event"
                                      method="post">

                                    <input type="hidden"
                                           name="eventId"
                                           value="<%= event.getEventId() %>">

                                    <button type="submit"
                                            class="book-button">
                                        Book Now
                                    </button>
                                </form>

                            <% } else { %>

                                <a class="book-button"
                                   href="<%= request.getContextPath() %>/login.jsp">
                                    Login to Book
                                </a>

                            <% } %>

                        </div>

                    </div>

                </article>

            <% } %>

        </div>

    <% } else { %>

        <div class="empty-state">
            <h3>No events available right now</h3>
            <p>Please check again later for upcoming events.</p>
        </div>

    <% } %>

</main>

<footer>
    &copy; 2026 Eventra. All rights reserved.
</footer>

</body>
</html>

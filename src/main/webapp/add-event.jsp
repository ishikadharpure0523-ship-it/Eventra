
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<%
    Object userId = session.getAttribute("userId");
    Object userRole = session.getAttribute("userRole");

    if (userId == null || !"ADMIN".equals(userRole)) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    String error = (String) request.getAttribute("error");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Add Event | Eventra</title>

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

        header a {
            color: white;
            text-decoration: none;
            margin-left: 18px;
        }

        .container {
            max-width: 850px;
            margin: 35px auto;
            padding: 30px;
            background: white;
            border-radius: 12px;
            box-shadow: 0 4px 18px rgba(0, 0, 0, 0.08);
        }

        h1 {
            margin-top: 0;
            color: #172554;
        }

        .subtitle {
            color: #666;
            margin-bottom: 25px;
        }

        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 18px;
        }

        .form-group {
            display: flex;
            flex-direction: column;
            gap: 7px;
        }

        .full-width {
            grid-column: 1 / -1;
        }

        label {
            font-weight: bold;
            font-size: 14px;
        }

        input, select, textarea {
            width: 100%;
            padding: 11px;
            border: 1px solid #ccd2df;
            border-radius: 6px;
            font-size: 14px;
            font-family: inherit;
        }

        textarea {
            min-height: 100px;
            resize: vertical;
        }

        input:focus, select:focus, textarea:focus {
            outline: none;
            border-color: #2563eb;
        }

        .required {
            color: #dc2626;
        }

        .error {
            background: #fee2e2;
            color: #991b1b;
            padding: 12px;
            border-radius: 6px;
            margin-bottom: 20px;
        }

        .buttons {
            display: flex;
            gap: 12px;
            margin-top: 25px;
        }

        button, .cancel {
            padding: 12px 20px;
            border-radius: 6px;
            border: none;
            font-size: 15px;
            text-decoration: none;
            cursor: pointer;
        }

        button {
            background: #2563eb;
            color: white;
        }

        button:hover {
            background: #1d4ed8;
        }

        .cancel {
            background: #e5e7eb;
            color: #222;
        }

        @media (max-width: 600px) {
            .container {
                margin: 18px;
                padding: 20px;
            }

            .form-grid {
                grid-template-columns: 1fr;
            }

            .full-width {
                grid-column: auto;
            }
        }
    </style>
</head>

<body>

<header>
    <h2>Eventra</h2>

    <nav>
        <a href="<%= request.getContextPath() %>/admin">Dashboard</a>
        <a href="<%= request.getContextPath() %>/events">Events</a>
        <a href="<%= request.getContextPath() %>/logout">Logout</a>
    </nav>
</header>

<main class="container">

    <h1>Add a New Event</h1>

    <p class="subtitle">
        Enter the event details below to publish it on Eventra.
        Fields marked with * are required.
    </p>

    <% if (error != null) { %>
        <div class="error">
            <%= error %>
        </div>
    <% } %>

    <form action="<%= request.getContextPath() %>/add-event"
          method="post">

        <div class="form-grid">

            <div class="form-group full-width">
                <label for="title">
                    Event Title <span class="required">*</span>
                </label>
                <input type="text" id="title" name="title"
                       maxlength="150" required>
            </div>

            <div class="form-group full-width">
                <label for="description">Description</label>
                <textarea id="description" name="description"
                          placeholder="Describe the event"></textarea>
            </div>

            <div class="form-group">
                <label for="category">Category</label>
                <select id="category" name="category">
                    <option value="">Select a category</option>
                    <option value="Technology">Technology</option>
                    <option value="Music">Music</option>
                    <option value="Education">Education</option>
                    <option value="Business">Business</option>
                    <option value="Arts">Arts</option>
                    <option value="Sports">Sports</option>
                    <option value="Other">Other</option>
                </select>
            </div>

            <div class="form-group">
                <label for="venue">
                    Venue <span class="required">*</span>
                </label>
                <input type="text" id="venue" name="venue"
                       maxlength="200" required>
            </div>

            <div class="form-group">
                <label for="eventDate">
                    Event Date <span class="required">*</span>
                </label>
                <input type="date" id="eventDate" name="eventDate"
                       required>
            </div>

            <div class="form-group">
                <label for="eventTime">
                    Event Time <span class="required">*</span>
                </label>
                <input type="time" id="eventTime" name="eventTime"
                       required>
            </div>

            <div class="form-group">
                <label for="price">
                    Ticket Price <span class="required">*</span>
                </label>
                <input type="number" id="price" name="price"
                       min="0" step="0.01" required>
            </div>

            <div class="form-group">
                <label for="capacity">
                    Total Capacity <span class="required">*</span>
                </label>
                <input type="number" id="capacity" name="capacity"
                       min="1" required>
            </div>

            <div class="form-group full-width">
                <label for="imageUrl">Event Image URL</label>
                <input type="url" id="imageUrl" name="imageUrl"
                       placeholder="https://example.com/event-image.jpg">
            </div>

        </div>

        <div class="buttons">
            <button type="submit">Add Event</button>

            <a class="cancel"
               href="<%= request.getContextPath() %>/admin">
                Cancel
            </a>
        </div>

    </form>

</main>

</body>
</html>

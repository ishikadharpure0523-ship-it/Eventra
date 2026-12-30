
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Eventra | Discover Events</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: Arial, sans-serif;
            background: #f5f7fb;
            color: #20243a;
        }

        nav {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 22px 8%;
            background: white;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
        }

        .logo {
            font-size: 27px;
            font-weight: bold;
            color: #5546e8;
        }

        .nav-links a {
            text-decoration: none;
            color: #33384d;
            margin-left: 24px;
            font-weight: 600;
        }

        .nav-links .register {
            background: #5546e8;
            color: white;
            padding: 11px 18px;
            border-radius: 7px;
        }

        .hero {
            min-height: 75vh;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            text-align: center;
            padding: 50px 20px;
            background: linear-gradient(135deg, #eef0ff, #f9faff);
        }

        .hero h1 {
            font-size: clamp(38px, 5vw, 62px);
            max-width: 850px;
            line-height: 1.15;
            margin-bottom: 22px;
        }

        .hero h1 span {
            color: #5546e8;
        }

        .hero p {
            max-width: 650px;
            color: #666b7d;
            font-size: 18px;
            line-height: 1.7;
            margin-bottom: 32px;
        }

        .buttons a {
            display: inline-block;
            text-decoration: none;
            padding: 14px 24px;
            margin: 6px;
            border-radius: 7px;
            font-weight: bold;
        }

        .primary {
            background: #5546e8;
            color: white;
        }

        .secondary {
            border: 1px solid #5546e8;
            color: #5546e8;
            background: white;
        }

        .features {
            display: flex;
            justify-content: center;
            gap: 25px;
            flex-wrap: wrap;
            padding: 45px 8%;
        }

        .feature {
            background: white;
            padding: 28px;
            border-radius: 12px;
            width: 280px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.04);
        }

        .feature h3 {
            margin-bottom: 12px;
        }

        .feature p {
            color: #666b7d;
            line-height: 1.6;
        }

        footer {
            text-align: center;
            padding: 22px;
            color: #777;
            background: white;
        }

        @media (max-width: 600px) {
            nav {
                padding: 18px 5%;
                flex-wrap: wrap;
                gap: 15px;
            }

            .nav-links a {
                margin-left: 10px;
            }
        }
    </style>
</head>

<body>

    <nav>
        <div class="logo">Eventra</div>

        <div class="nav-links">
            <a href="index.jsp">Home</a>
            <a href="events">Explore Events</a>
            <a href="login.jsp">Login</a>
            <a href="register.jsp" class="register">Register</a>
        </div>
    </nav>

    <section class="hero">
        <h1>Discover Experiences.<br>
            <span>Create Memories.</span>
        </h1>

        <p>
            Find events that match your interests, explore new experiences,
            and reserve your spot — all in one place.
        </p>

        <div class="buttons">
            <a href="events" class="primary">Explore Events</a>
            <a href="register.jsp" class="secondary">Get Started</a>
        </div>
    </section>

    <section class="features">
        <div class="feature">
            <h3>Discover Events</h3>
            <p>Explore upcoming events across different categories and interests.</p>
        </div>

        <div class="feature">
            <h3>Easy Registration</h3>
            <p>Create an account and reserve your place at your favourite events.</p>
        </div>

        <div class="feature">
            <h3>Manage Bookings</h3>
            <p>View your registrations and keep track of your event plans.</p>
        </div>
    </section>

    <footer>
        &copy; 2026 Eventra. All rights reserved.
    </footer>

</body>
</html>

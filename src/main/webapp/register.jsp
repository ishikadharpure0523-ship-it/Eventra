
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register | Eventra</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: Arial, sans-serif;
            background: #f3f5fc;
            color: #252943;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }

        nav {
            background: white;
            padding: 20px 8%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
        }

        .logo {
            color: #5546e8;
            font-size: 26px;
            font-weight: bold;
            text-decoration: none;
        }

        nav a:not(.logo) {
            color: #444861;
            text-decoration: none;
            margin-left: 20px;
        }

        main {
            flex: 1;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 40px 18px;
        }

        .register-card {
            background: white;
            width: 100%;
            max-width: 460px;
            padding: 36px;
            border-radius: 14px;
            box-shadow: 0 8px 30px rgba(35, 40, 80, 0.08);
        }

        .register-card h1 {
            font-size: 29px;
            margin-bottom: 10px;
        }

        .subtitle {
            color: #777b8e;
            margin-bottom: 28px;
            line-height: 1.5;
        }

        .form-group {
            margin-bottom: 18px;
        }

        label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            font-size: 14px;
        }

        input {
            width: 100%;
            padding: 12px 13px;
            border: 1px solid #d9dbea;
            border-radius: 7px;
            font-size: 15px;
            outline: none;
        }

        input:focus {
            border-color: #5546e8;
            box-shadow: 0 0 0 3px rgba(85, 70, 232, 0.1);
        }

        button {
            width: 100%;
            padding: 13px;
            background: #5546e8;
            color: white;
            border: none;
            border-radius: 7px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            margin-top: 5px;
        }

        button:hover {
            background: #4335cc;
        }

        .message {
            padding: 11px;
            border-radius: 6px;
            margin-bottom: 18px;
            font-size: 14px;
            line-height: 1.5;
        }

        .error {
            background: #fff0f0;
            color: #b42318;
        }

        .bottom-text {
            text-align: center;
            margin-top: 22px;
            color: #777b8e;
            font-size: 14px;
        }

        .bottom-text a {
            color: #5546e8;
            text-decoration: none;
            font-weight: bold;
        }

        footer {
            text-align: center;
            padding: 20px;
            color: #777b8e;
            font-size: 13px;
        }

        @media (max-width: 480px) {
            .register-card {
                padding: 25px 20px;
            }

            nav {
                padding: 18px 5%;
            }
        }
    </style>
</head>

<body>

    <nav>
        <a href="index.jsp" class="logo">Eventra</a>

        <div>
            <a href="index.jsp">Home</a>
            <a href="events">Explore Events</a>
        </div>
    </nav>

    <main>
        <div class="register-card">

            <h1>Create your account</h1>

            <p class="subtitle">
                Join Eventra and start discovering exciting events.
            </p>

            <% if (request.getAttribute("error") != null) { %>
                <div class="message error">
                    <%= request.getAttribute("error") %>
                </div>
            <% } %>

            <form action="register" method="post">

                <div class="form-group">
                    <label for="name">Full Name</label>
                    <input type="text"
                           id="name"
                           name="name"
                           placeholder="Enter your full name"
                           maxlength="100"
                           autocomplete="name"
                           required>
                </div>

                <div class="form-group">
                    <label for="email">Email Address</label>
                    <input type="email"
                           id="email"
                           name="email"
                           placeholder="Enter your email"
                           maxlength="150"
                           autocomplete="email"
                           required>
                </div>

                <div class="form-group">
                    <label for="phone">Phone Number</label>
                    <input type="tel"
                           id="phone"
                           name="phone"
                           placeholder="Enter your phone number"
                           maxlength="20"
                           autocomplete="tel"
                           required>
                </div>

                <div class="form-group">
                    <label for="password">Password</label>
                    <input type="password"
                           id="password"
                           name="password"
                           placeholder="Create a password"
                           minlength="8"
                           autocomplete="new-password"
                           required>
                </div>

                <button type="submit">Create Account</button>

            </form>

            <p class="bottom-text">
                Already have an account?
                <a href="login.jsp">Login</a>
            </p>

        </div>
    </main>

    <footer>
        &copy; 2026 Eventra. All rights reserved.
    </footer>

</body>
</html>

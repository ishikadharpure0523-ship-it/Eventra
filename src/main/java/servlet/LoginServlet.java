package servlet;

import java.io.IOException;

import dao.UserDAO;
import model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        if (email == null || email.trim().isEmpty()
                || password == null || password.isEmpty()) {

            request.setAttribute(
                    "error",
                    "Please enter your email address and password."
            );

            request.getRequestDispatcher("/login.jsp")
                   .forward(request, response);
            return;
        }

        User user = userDAO.getUserByEmail(email.trim());

        if (user != null
                && userDAO.verifyPasswordAndUpgrade(user, password)) {

            HttpSession session = request.getSession(true);

            // Prevent session fixation after successful login.
            request.changeSessionId();

            // Do not retain the password or password hash in the session.
            user.setPassword(null);

            session.setAttribute("user", user);
            session.setAttribute("userId", user.getUserId());
            session.setAttribute("userName", user.getName());
            session.setAttribute("userRole", user.getRole());

            if ("ADMIN".equals(user.getRole())) {

                response.sendRedirect(
                        request.getContextPath() + "/admin"
                );

            } else {

                response.sendRedirect(
                        request.getContextPath() + "/events"
                );
            }

        } else {

            request.setAttribute(
                    "error",
                    "Invalid email address or password."
            );

            request.getRequestDispatcher("/login.jsp")
                   .forward(request, response);
        }
    }
}
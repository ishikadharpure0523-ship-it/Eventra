
package servlet;

import java.io.IOException;

import dao.UserDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import model.User;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String phone = request.getParameter("phone");

        if (name == null || name.trim().isEmpty()
                || email == null || email.trim().isEmpty()
                || password == null || password.isEmpty()) {

            request.setAttribute(
                    "error",
                    "Name, email, and password are required."
            );

            request.getRequestDispatcher("/register.jsp")
                   .forward(request, response);
            return;
        }

        // Basic password length validation.
        if (password.length() < 8 || password.length() > 128) {

            request.setAttribute(
                    "error",
                    "Password must contain between 8 and 128 characters."
            );

            request.getRequestDispatcher("/register.jsp")
                   .forward(request, response);
            return;
        }

        User user = new User();

        user.setName(name.trim());
        user.setEmail(email.trim());
        user.setPassword(password);
        user.setPhone(phone == null ? "" : phone.trim());

        // UserDAO hashes the password before storing it.
        boolean registered = userDAO.registerUser(user);

        if (registered) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/login.jsp?registered=success"
            );

        } else {

            request.setAttribute(
                    "error",
                    "Registration failed. The email may already be registered "
                    + "or a database error occurred."
            );

            request.getRequestDispatcher("/register.jsp")
                   .forward(request, response);
        }
    }
}


package servlet;

import java.io.IOException;
import java.util.List;

import dao.RegistrationDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.Registration;

@WebServlet("/my-registrations")
public class MyRegistrationsServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final RegistrationDAO registrationDAO =
            new RegistrationDAO();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        // Check whether the user is logged in
        if (session == null
                || session.getAttribute("userId") == null) {

            response.sendRedirect(
                    request.getContextPath() + "/login.jsp");
            return;
        }

        int userId = (Integer) session.getAttribute("userId");

        // Retrieve the user's registrations
        List<Registration> registrations =
                registrationDAO.getRegistrationsByUser(userId);

        request.setAttribute("registrations", registrations);

        // Forward the registrations to the JSP page
        request.getRequestDispatcher("/my-registrations.jsp")
               .forward(request, response);
    }
}

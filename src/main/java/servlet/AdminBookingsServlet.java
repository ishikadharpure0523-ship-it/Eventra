
package servlet;

import java.io.IOException;
import java.util.List;

import dao.RegistrationDAO;
import model.Registration;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/admin-bookings")
public class AdminBookingsServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final RegistrationDAO registrationDAO =
            new RegistrationDAO();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        // Check the administrator's session
        HttpSession session = request.getSession(false);

        if (session == null
                || session.getAttribute("userId") == null
                || !"ADMIN".equals(session.getAttribute("userRole"))) {

            response.sendRedirect(
                    request.getContextPath() + "/login.jsp"
            );
            return;
        }

        // Retrieve all registrations
        List<Registration> registrations =
                registrationDAO.getAllRegistrations();

        // Make registrations available to the JSP page
        request.setAttribute("registrations", registrations);

        // Display the administrator's booking page
        request.getRequestDispatcher("/admin-bookings.jsp")
               .forward(request, response);
    }
}

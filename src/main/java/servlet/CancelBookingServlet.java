
package servlet;

import java.io.IOException;

import dao.RegistrationDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/cancel-booking")
public class CancelBookingServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final RegistrationDAO registrationDAO =
            new RegistrationDAO();

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        // Ensure that the user is logged in
        if (session == null
                || session.getAttribute("userId") == null) {

            response.sendRedirect(
                    request.getContextPath() + "/login.jsp");
            return;
        }

        int userId = (Integer) session.getAttribute("userId");

        String registrationIdParameter =
                request.getParameter("registrationId");

        // Validate the registration ID
        if (registrationIdParameter == null
                || registrationIdParameter.trim().isEmpty()) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/my-registrations?cancelled=failed");
            return;
        }

        int registrationId;

        try {
            registrationId = Integer.parseInt(
                    registrationIdParameter);
        } catch (NumberFormatException e) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/my-registrations?cancelled=failed");
            return;
        }

        if (registrationId <= 0) {
            response.sendRedirect(
                    request.getContextPath()
                    + "/my-registrations?cancelled=failed");
            return;
        }

        // Cancel only a booking belonging to this user
        boolean cancelled = registrationDAO.cancelRegistration(
                registrationId, userId);

        if (cancelled) {
            response.sendRedirect(
                    request.getContextPath()
                    + "/my-registrations?cancelled=success");
        } else {
            response.sendRedirect(
                    request.getContextPath()
                    + "/my-registrations?cancelled=failed");
        }
    }
}

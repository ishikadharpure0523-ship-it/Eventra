
package servlet;

import java.io.IOException;

import dao.RegistrationDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/book-event")
public class BookEventServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final RegistrationDAO registrationDAO =
            new RegistrationDAO();

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null
                || session.getAttribute("userId") == null) {

            response.sendRedirect(
                    request.getContextPath() + "/login.jsp");
            return;
        }

        int userId = (Integer) session.getAttribute("userId");

        String eventIdParameter = request.getParameter("eventId");

        if (eventIdParameter == null
                || eventIdParameter.trim().isEmpty()) {

            response.sendRedirect(
                    request.getContextPath() + "/events?booking=invalid");
            return;
        }

        int eventId;

        try {
            eventId = Integer.parseInt(eventIdParameter);
        } catch (NumberFormatException e) {
            response.sendRedirect(
                    request.getContextPath() + "/events?booking=invalid");
            return;
        }

        if (eventId <= 0) {
            response.sendRedirect(
                    request.getContextPath() + "/events?booking=invalid");
            return;
        }

        boolean booked =
                registrationDAO.registerForEvent(userId, eventId);

        if (booked) {
            response.sendRedirect(
                    request.getContextPath()
                    + "/events?booking=success");
        } else {
            response.sendRedirect(
                    request.getContextPath()
                    + "/events?booking=failed");
        }
    }
}



package servlet;

import java.io.IOException;
import java.util.List;

import dao.EventDAO;
import model.Event;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/admin-events")
public class AdminEventsServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final EventDAO eventDAO = new EventDAO();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        // Check whether an administrator is logged in
        if (session == null
                || session.getAttribute("userId") == null
                || !"ADMIN".equals(session.getAttribute("userRole"))) {

            response.sendRedirect(
                    request.getContextPath() + "/login.jsp"
            );
            return;
        }

        // Retrieve all events from the database
        List<Event> events = eventDAO.getAllEvents();

        // Send the event list to the JSP page
        request.setAttribute("events", events);

        request.getRequestDispatcher("/admin-events.jsp")
               .forward(request, response);
    }
}

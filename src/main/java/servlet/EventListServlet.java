
package servlet;

import java.io.IOException;
import java.util.List;

import dao.EventDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import model.Event;

@WebServlet("/events")
public class EventListServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final EventDAO eventDAO = new EventDAO();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        List<Event> events = eventDAO.getAllEvents();

        request.setAttribute("events", events);

        request.getRequestDispatcher("/events.jsp")
               .forward(request, response);
    }
}


package servlet;

import java.io.IOException;
import java.sql.Date;
import java.sql.Time;

import dao.EventDAO;
import model.Event;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/add-event")
public class AddEventServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final EventDAO eventDAO = new EventDAO();

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        // Only administrators can add events
        if (session == null
                || !"ADMIN".equals(session.getAttribute("userRole"))) {

            response.sendRedirect(
                    request.getContextPath() + "/login.jsp"
            );
            return;
        }

        try {
            String title = request.getParameter("title");
            String description = request.getParameter("description");
            String category = request.getParameter("category");
            String venue = request.getParameter("venue");
            String eventDate = request.getParameter("eventDate");
            String eventTime = request.getParameter("eventTime");
            String price = request.getParameter("price");
            String capacity = request.getParameter("capacity");
            String imageUrl = request.getParameter("imageUrl");

            // Validate required fields
            if (title == null || title.trim().isEmpty()
                    || venue == null || venue.trim().isEmpty()
                    || eventDate == null || eventDate.isEmpty()
                    || eventTime == null || eventTime.isEmpty()
                    || price == null || price.isEmpty()
                    || capacity == null || capacity.isEmpty()) {

                request.setAttribute(
                        "error",
                        "Please fill in all required fields."
                );

                request.getRequestDispatcher("/add-event.jsp")
                       .forward(request, response);
                return;
            }

            // Create the event object
            Event event = new Event();

            event.setTitle(title.trim());
            event.setDescription(description);
            event.setCategory(category);
            event.setVenue(venue.trim());
            event.setEventDate(Date.valueOf(eventDate));
            event.setEventTime(Time.valueOf(eventTime + ":00"));
            event.setPrice(Double.parseDouble(price));
            event.setCapacity(Integer.parseInt(capacity));
            event.setImageUrl(imageUrl);

            int adminId = (Integer) session.getAttribute("userId");
            event.setCreatedBy(adminId);

            // Save the event to the database
            boolean added = eventDAO.addEvent(event);

            if (added) {
                response.sendRedirect(
                        request.getContextPath()
                        + "/admin?eventAdded=success"
                );
            } else {
                request.setAttribute(
                        "error",
                        "The event could not be added."
                );

                request.getRequestDispatcher("/add-event.jsp")
                       .forward(request, response);
            }

        } catch (IllegalArgumentException e) {
            request.setAttribute(
                    "error",
                    "Please enter a valid date, time, price, and capacity."
            );

            request.getRequestDispatcher("/add-event.jsp")
                   .forward(request, response);

        } catch (Exception e) {
            throw new ServletException(
                    "An error occurred while adding the event.", e
            );
        }
    }
}

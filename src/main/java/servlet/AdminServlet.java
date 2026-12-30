
package servlet;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/admin")
public class AdminServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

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

        // Check whether the logged-in user is an admin
        String userRole = (String) session.getAttribute("userRole");

        if (userRole == null || !userRole.equals("ADMIN")) {

            response.sendRedirect(
                    request.getContextPath() + "/events");
            return;
        }

        // Allow authorized administrators to access the dashboard
        request.getRequestDispatcher("/admin-dashboard.jsp")
               .forward(request, response);
    }
}

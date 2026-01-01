package gym.com;

import java.io.IOException;
import java.util.Calendar;
import java.util.List;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;

@WebServlet("/admin")
public class AdminServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws IOException, ServletException {
        try {
            List<User> users = UserDAO.getAllUsers();
            req.setAttribute("users", users);
            RequestDispatcher rd = req.getRequestDispatcher("admin.jsp");
            rd.forward(req, res);
        } catch(Exception e){
            e.printStackTrace();
        }
    }

    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException, ServletException {
        String email = req.getParameter("email");
        String plan = req.getParameter("plan");
        int months = Integer.parseInt(req.getParameter("months"));

        try {
            // Calculate expiry
            Calendar cal = Calendar.getInstance();
            cal.add(Calendar.MONTH, months);
            java.sql.Date expiry = new java.sql.Date(cal.getTimeInMillis());

            // Update membership  
            UserDAO.updateMembership(email, plan, expiry);

            // Refresh session if admin updates themselves
            User sessionUser = (User) req.getSession().getAttribute("user");
            if(sessionUser != null && sessionUser.getEmail().equals(email)){
                sessionUser.setPlan(plan);
                sessionUser.setExpiry(expiry.toString());
                req.getSession().setAttribute("user", sessionUser);
            }

            // Redirect to GET to refresh user list
            res.sendRedirect("admin");
        } catch(Exception e){
            e.printStackTrace();
            res.getWriter().println("Error: " + e.getMessage());
        }
    }
}

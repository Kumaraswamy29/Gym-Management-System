package gym.com;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.*;

public class LoginServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        try {
        	User u = UserDAO.login(email, password);
        	if (u != null) {
        	    HttpSession session = request.getSession();
        	    session.setAttribute("user", u);
        	    response.sendRedirect("dashboard.jsp");
        	}

             else {
                response.sendRedirect("login.jsp?error=Invalid Credentials");
            }
        } catch(Exception e){
            e.printStackTrace();
            response.getWriter().println("Error: "+e.getMessage());
        }
    }
}

<%@ page import="gym.com.User, gym.com.UserDAO, java.util.Calendar, java.sql.Date" %>
<%
String email = request.getParameter("email");
String plan = request.getParameter("plan");
String monthsStr = request.getParameter("months");

if(email != null && plan != null && monthsStr != null){

    int months = Integer.parseInt(monthsStr);

    Calendar cal = Calendar.getInstance();
    cal.add(Calendar.MONTH, months);
    Date expiry = new Date(cal.getTimeInMillis());

    try {
        UserDAO.updateMembership(email, plan, expiry);

        // refresh session user if same user
        User sessionUser = (User) session.getAttribute("user");
        if(sessionUser != null && sessionUser.getEmail().equals(email)){
            sessionUser.setPlan(plan);
            sessionUser.setExpiry(expiry.toString());
            session.setAttribute("user", sessionUser);
        }

        out.println("<p style='color:green;'>Membership updated for " + email +
                "<br>Plan: " + plan +
                "<br>Expiry: " + expiry + "</p>");

    } catch(Exception e){
        out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
    }
} else {
    out.println("<p style='color:red;'>Invalid request</p>");
}
%>

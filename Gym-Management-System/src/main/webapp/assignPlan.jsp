<%@ page import="gym.com.User, gym.com.UserDAO, java.util.Calendar, java.sql.Date" %>
<%
if(request.getMethod().equalsIgnoreCase("POST")){
    String email = request.getParameter("email");
    String plan = request.getParameter("plan");
    int months = Integer.parseInt(request.getParameter("months"));

    Calendar cal = Calendar.getInstance();
    cal.add(Calendar.MONTH, months);
    java.sql.Date expiry = new java.sql.Date(cal.getTimeInMillis());

    try{
        // Update DB
        UserDAO.updateMembership(email, plan, expiry);

        // Update session if current logged-in user
        User sessionUser = (User) session.getAttribute("user");
        if(sessionUser != null && sessionUser.getEmail().equals(email)){
            sessionUser.setPlan(plan);
            sessionUser.setExpiry(expiry.toString());
            session.setAttribute("user", sessionUser);
        }
%>
<p style="color:green;">Membership updated for <%= email %>! Plan: <%= plan %>, Expiry: <%= expiry %></p>
<%
    } catch(Exception e){
%>
<p style="color:red;">Error: <%= e.getMessage() %></p>
<%
    }
}
%>

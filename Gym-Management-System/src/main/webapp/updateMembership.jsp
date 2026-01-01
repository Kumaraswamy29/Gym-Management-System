<%@ page import="gym.com.UserDAO, gym.com.User, java.util.Calendar" %>
<%
User u = (User) session.getAttribute("user");
if (u == null) {
    response.sendRedirect("login.jsp");
    return;
}

String plan = request.getParameter("plan"); // Basic / Premium / Pro
int months = Integer.parseInt(request.getParameter("months"));

Calendar cal = Calendar.getInstance();
cal.add(Calendar.MONTH, months);
java.sql.Date expiry = new java.sql.Date(cal.getTimeInMillis());

// 1️⃣ Update DB
UserDAO.updateMembership(u.getEmail(), plan, expiry);

// 2️⃣ UPDATE SESSION USER (THIS FIXES YOUR ISSUE)
u.setPlan(plan);
u.setExpiry(expiry.toString());
session.setAttribute("user", u);

// 3️⃣ Redirect
response.sendRedirect("dashboard.jsp");
%>

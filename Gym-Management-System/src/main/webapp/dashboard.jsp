<%@ page import="gym.com.User, gym.com.UserDAO, java.util.Calendar, java.sql.Date" %>
<%
User user = (User) session.getAttribute("user");
if (user == null) {
    response.sendRedirect("login.jsp");
    return;
}

// Handle membership update
String message = null;
if ("POST".equalsIgnoreCase(request.getMethod())) {
    String plan = request.getParameter("plan");
    int months = Integer.parseInt(request.getParameter("months"));

    Calendar cal = Calendar.getInstance();
    cal.add(Calendar.MONTH, months);
    Date expiry = new Date(cal.getTimeInMillis());

    try {
        UserDAO.updateMembership(user.getEmail(), plan, expiry);
        user.setPlan(plan);
        user.setExpiry(expiry.toString());
        session.setAttribute("user", user);

        message = "Membership updated! Plan: " + plan + ", Expiry: " + expiry;
    } catch (Exception e) {
        message = "Error: " + e.getMessage();
    }
}
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Dashboard - PowerFit Gym</title>
<link rel="stylesheet" href="css/style.css">
<style>
body {
    font-family: 'Poppins', sans-serif;
    background: linear-gradient(135deg, #0f0f0f, #1c1c1c);
    color: #fff;
    display: flex;
    justify-content: center;
    align-items: center;
    min-height: 100vh;
    flex-direction: column;
}

.container {
    background: rgba(255,255,255,0.05);
    padding: 40px 50px;
    border-radius: 20px;
    backdrop-filter: blur(15px);
    text-align: center;
    width: 400px;
}

h1, h2, h3 {
    color: #ff3d00;
}

form select, form input {
    width: 80%;
    padding: 10px;
    margin: 10px 0;
    border-radius: 10px;
    border: none;
    outline: none;
}

button {
    padding: 10px 25px;
    background: linear-gradient(135deg, #ff3d00, #ff6f00);
    border: none;
    border-radius: 50px;
    color: #fff;
    cursor: pointer;
    margin-top: 10px;
}

button:hover {
    opacity: 0.9;
}

p {
    margin: 5px 0;
}

a {
    color: #ff3d00;
    text-decoration: none;
}

a:hover {
    text-decoration: underline;
}

.message {
    background: rgba(0,255,0,0.2);
    padding: 10px;
    border-radius: 10px;
    margin-bottom: 15px;
}
</style>
</head>
<body>
<div class="container">
    <h2>Welcome, <%= user.getName() %></h2>
    <h3>Role: <%= user.getRole() %></h3>

    <h3>Membership Plan</h3>
    <p><%= user.getPlan() != null ? user.getPlan() : "No Plan" %></p>

    <h3>Expiry Date</h3>
    <p><%= user.getExpiry() != null ? user.getExpiry() : "N/A" %></p>

    <% if (message != null) { %>
        <div class="message"><%= message %></div>
    <% } %>

    <hr>

    <h3>Update Membership</h3>
    <form method="post">
        <select name="plan" required>
            <option value="">Select Plan</option>
            <option value="Basic">Basic</option>
            <option value="Premium">Premium</option>
            <option value="Pro">Pro</option>
        </select>
        <input type="number" name="months" placeholder="Duration (months)" min="1" max="24" required>
        <br>
        <button type="submit">Update Membership</button>
    </form>

    <br>
    <a href="logout.jsp">Logout</a>
</div>
</body>
</html>

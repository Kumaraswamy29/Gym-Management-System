<%@ page import="gym.com.User, gym.com.UserDAO" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
String error = null;
if(request.getMethod().equalsIgnoreCase("POST")){
    String name = request.getParameter("name");
    String email = request.getParameter("email");
    String password = request.getParameter("password");

    User u = new User();
    u.setName(name);
    u.setEmail(email);
    u.setPassword(password);

    try {
        UserDAO.register(u);
        response.sendRedirect("login.jsp");
        return;
    } catch(Exception e) {
        error = "Email already exists or database error!";
    }
}
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Register - PowerFit Gym</title>
<link rel="stylesheet" href="css/style.css">
<style>
body {
    margin: 0;
    padding: 0;
    font-family: 'Poppins', sans-serif;
    background: linear-gradient(135deg, #0f0f0f, #1c1c1c);
    display: flex;
    justify-content: center;
    align-items: center;
    min-height: 100vh;
}

.container {
    background: rgba(255, 255, 255, 0.05);
    padding: 50px 40px;
    border-radius: 20px;
    backdrop-filter: blur(15px);
    text-align: center;
    width: 350px;
    box-shadow: 0 8px 32px 0 rgba(255, 255, 255, 0.1);
    border: 1px solid rgba(255, 255, 255, 0.18);
}

h2 {
    color: #ff3d00;
    margin-bottom: 30px;
}

input[type="text"], input[type="email"], input[type="password"] {
    width: 80%;
    padding: 12px 15px;
    margin: 10px 0;
    border-radius: 10px;
    border: none;
    outline: none;
    font-size: 14px;
}

button {
    padding: 12px 25px;
    margin-top: 15px;
    width: 80%;
    font-size: 16px;
    border: none;
    border-radius: 50px;
    background: linear-gradient(135deg, #ff3d00, #ff6f00);
    color: #fff;
    cursor: pointer;
    transition: 0.3s;
}

button:hover {
    opacity: 0.9;
    transform: scale(1.03);
}

p {
    margin: 15px 0 0;
    color: #fff;
}

a {
    color: #ff3d00;
    text-decoration: none;
    transition: 0.3s;
}

a:hover {
    text-decoration: underline;
    color: #ffa040;
}

.error {
    color: #ff3d00;
    margin-bottom: 15px;
}
</style>
</head>
<body>
<div class="container">
    <h2>Register</h2>

    <% if(error != null){ %>
        <p class="error"><%= error %></p>
    <% } %>

    <form method="post">
        <input type="text" name="name" placeholder="Name" required><br>
        <input type="email" name="email" placeholder="Email" required><br>
        <input type="password" name="password" placeholder="Password" required><br>
        <button type="submit">Register</button>
    </form>
    <p>Already have an account? <a href="login.jsp">Login here</a></p>
</div>
</body>
</html>

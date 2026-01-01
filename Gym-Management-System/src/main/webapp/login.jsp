<%@ page import="gym.com.User, gym.com.UserDAO" %>
<%
if ("POST".equalsIgnoreCase(request.getMethod())) {
    String email = request.getParameter("email");
    String password = request.getParameter("password");

    User user = UserDAO.login(email, password);

    if (user != null) {
        session.invalidate();
        session = request.getSession(true);
        session.setAttribute("user", user);
        response.sendRedirect("dashboard.jsp");
        return;
    } else {
        out.println("<p style='color:red; text-align:center;'>Invalid login credentials!</p>");
    }
}
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Login - PowerFit Gym</title>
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

input[type="email"], input[type="password"] {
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

a {
    display: block;
    margin-top: 20px;
    color: #ff3d00;
    text-decoration: none;
    transition: 0.3s;
}

a:hover {
    text-decoration: underline;
    color: #ffa040;
}

p {
    margin: 10px 0;
}
</style>
</head>
<body>
<div class="container">
    <h2>Login</h2>
    <form method="post">
        <input type="email" name="email" placeholder="Email" required>
        <input type="password" name="password" placeholder="Password" required>
        <button type="submit">Login</button>
    </form>
    <a href="register.jsp">Don't have an account? Register</a>
</div>
</body>
</html>

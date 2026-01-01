<%@ page import="java.util.*, gym.com.User" %>
<%
List<User> users = (List<User>) request.getAttribute("users");
%>

<html>
<head>
<title>Admin Dashboard</title>
</head>
<body>

<h2>All Users</h2>

<table border="1" cellpadding="10">
<tr>
    <th>Name</th>
    <th>Email</th>
    <th>Role</th>
    <th>Plan</th>
    <th>Expiry</th>
</tr>

<% for(User u : users){ %>
<tr>
    <td><%= u.getName() %></td>
    <td><%= u.getEmail() %></td>
    <td><%= u.getRole() %></td>
    <td><%= u.getPlan() != null ? u.getPlan() : "No Plan" %></td>
    <td><%= u.getExpiry() != null ? u.getExpiry() : "N/A" %></td>
</tr>
<% } %>

</table>
</body>
</html>

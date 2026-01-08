<%@ page contentType="text/html; charset=UTF-8" %>
<%
String user = (String) session.getAttribute("username");
if (user == null) {
    response.sendRedirect("login.jsp");
    return;
}
%>
<!DOCTYPE html>
<html>
<head>
<title>Welcome</title>
<style>
body{
  margin:0;
  height:100vh;
  display:flex;
  justify-content:center;
  align-items:center;
  background:linear-gradient(135deg,#11998e,#38ef7d);
  font-family:Arial;
}
.card{
  background:white;
  padding:30px;
  border-radius:12px;
  box-shadow:0 15px 25px rgba(0,0,0,.3);
  text-align:center;
}
a{
  padding:10px 20px;
  background:#e63946;
  color:white;
  text-decoration:none;
  border-radius:6px;
}
</style>
</head>
<body>

<div class="card">
<h2>Welcome, <%= user %></h2>
<p>Login Successful</p>
<a href="<%= request.getContextPath() %>/Logout">Logout</a>
</div>

</body>
</html>

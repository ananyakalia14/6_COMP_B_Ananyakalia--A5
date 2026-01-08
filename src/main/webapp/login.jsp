<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<title>Login</title>
<style>
body{
  margin:0;
  height:100vh;
  display:flex;
  justify-content:center;
  align-items:center;
  background:linear-gradient(135deg,#667eea,#764ba2);
  font-family:Arial;
}
.card{
  width:320px;
  background:white;
  padding:30px;
  border-radius:12px;
  box-shadow:0 15px 25px rgba(0,0,0,.3);
  text-align:center;
}
input{
  width:100%;
  padding:10px;
  margin:10px 0;
  border-radius:6px;
  border:1px solid #ccc;
}
button{
  width:100%;
  padding:10px;
  background:#667eea;
  color:white;
  border:none;
  border-radius:6px;
}
.error{color:red;}
</style>
</head>
<body>

<div class="card">
<h2>Login</h2>

<form action="<%= request.getContextPath() %>/login" method="post">
  <input type="text" name="username" placeholder="Username" required>
  <input type="password" name="password" placeholder="Password" required>
  <button type="submit">Login</button>
</form>

<div class="error">
<%= request.getAttribute("error") != null ? request.getAttribute("error") : "" %>
</div>
</div>

</body>
</html>

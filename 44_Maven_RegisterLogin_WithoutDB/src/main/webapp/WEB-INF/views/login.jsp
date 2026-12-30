<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login Page</title>
</head>
<body>
    <h1>LOGIN</h1>
    <form action="logServ" method="post">
        <label for="email">Email</label><br/>
        <input type="email" id="email" name="email" /><br/><br/>
        
        <label for="pass">Password</label><br/>
        <input type="password" id="pass" name="pass" /><br/><br/>
        
        <input type="submit" name="Login" />
    </form>
</body>
</html>
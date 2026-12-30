<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Register Page</title>
</head>
<body>
    <h1>REGISTER</h1>
    <form action="regServ" method="post">
        <label for="uname">Username</label><br/>
        <input type="text" id="uname" name="uname" /><br/><br/>
        
        <label for="email">Email</label><br/>
        <input type="email" id="email" name="email" /><br/><br/>
        
        <label for="pass">Password</label><br/>
        <input type="password" id="pass" name="pass" /><br/><br/>
        
        <label for="contact">Contact</label><br/>
        <input type="text" id="contact" name="contact" /><br/><br/>
        
        <input type="submit" name="Register" />
    </form>
</body>
</html>
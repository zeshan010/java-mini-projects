<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>BCrypt Password Hashing</title>
</head>
<body>
	<h2>BCrypt Password Hashing Application</h2>
	<form action="encrypt" method="post">
		<label for="pass">Password</label> 
		<input type="text" id="pass" name="pass" required /> 
		<input type="submit" value="Submit" />		
	</form>
</body>
</html>
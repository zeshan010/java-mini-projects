<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Homepage</title>
</head>
<body>
    <h1>HOMEPAGE</h1>
    <a href="<%=request.getContextPath()%>/nav?action=login">Login</a>  
    &nbsp;&nbsp;&nbsp; 
    <a href="<%=request.getContextPath()%>/nav?action=register">Register</a>
</body>
</html>
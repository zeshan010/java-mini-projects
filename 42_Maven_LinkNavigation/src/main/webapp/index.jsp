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
	<a href="<%=request.getContextPath()%>/nav?action=login">LOGIN</a>
	<a href="<%=request.getContextPath()%>/nav?action=register">REGISTER</a>
	<a href="<%=request.getContextPath()%>/nav?action=about">ABOUT</a>
	<a href="<%=request.getContextPath()%>/nav?action=contact">CONTACT</a>
</body>
</html>
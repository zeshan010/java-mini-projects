<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
   <h1>CONTACT</h1>
    <a href="<%=request.getContextPath()%>/nav?action=profile">PROFILE</a> &nbsp;&nbsp;&nbsp;&nbsp;
	<a href="<%=request.getContextPath()%>/nav?action=about">ABOUT</a> &nbsp;&nbsp;&nbsp;&nbsp;
	<a href="<%=request.getContextPath()%>/nav?action=contact">CONTACT</a> &nbsp;&nbsp;&nbsp;&nbsp;
	<a href="<%=request.getContextPath()%>/nav?action=login">LOGIN</a>&nbsp;/
	<a href="logoutServ">LOGOUT</a>
	<br/><br/>
	 Hello, ${model_name}
</body>
</html>
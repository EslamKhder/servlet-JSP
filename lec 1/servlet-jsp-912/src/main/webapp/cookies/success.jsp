<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

<%
	String language = request.getParameter("language");
	Cookie cookie = new Cookie("fav_language", language);
	cookie.setMaxAge(30);
	
	response.addCookie(cookie);
%>

<a href="/servlet-jsp-912/cookies/profile.jsp">Profile</a>
</body>
</html>
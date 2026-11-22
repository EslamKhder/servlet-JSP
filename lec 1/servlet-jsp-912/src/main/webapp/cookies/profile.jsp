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
    //  test1             value1
   //   test2          value2
 
   //   test3           value3
    //
	Cookie[] cookies = request.getCookies();

	String myLanguage = "no language";
	
	for(Cookie cookie: cookies){
		if (cookie.getName().equals("fav_language")) {
			myLanguage = cookie.getValue();
			break;
		}
	}
%>
<h1>myLanguage : <%=myLanguage %></h1>

<%
	if (myLanguage.equals("EN")) {
		out.print("<h1>Welcome</h1>");
	}

	if (myLanguage.equals("AR")) {
		out.print("<h1>مرحبا</h1>");
	}
	
	
%>
</body>
</html>
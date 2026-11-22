<%@page import="java.util.ArrayList"%>
<%@page import="java.util.List"%>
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
		List<String> items = (List<String>) session.getAttribute("orders");
		
		if(items == null) {
			items = new ArrayList();
			session.setAttribute("orders", items);
		}
		String selectedItem = request.getParameter("item");
		if (selectedItem != null) {
			items.add(selectedItem);
		}
		
	%>
	
	
	<%
	if (!items.isEmpty()) {
		for(String item: items){
			out.print("<h1>" + item + "</h1>");
		}
	} else {
		out.print("<h1>no item found</h1>");
	}
		
	%>
	
	
</body>
</html>
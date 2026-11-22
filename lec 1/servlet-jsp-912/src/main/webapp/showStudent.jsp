<%@page import="java.util.ArrayList"%>
<%@page import="java.util.List"%>
<%@page import="com.servlet.model.Student"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Show Student</title>
<style>
    body {
        margin: 0;
        padding: 40px;
        font-family: Arial, sans-serif;
        background-color: #f4f6f8;
        text-align: center;
    }

    h2 {
        display: inline-block;
        margin: 10px;
        padding: 15px 25px;
        background-color: white;
        color: #333;
        border-radius: 8px;
        box-shadow: 0 3px 10px rgba(0, 0, 0, 0.15);
        min-width: 150px;
    }
</style>
</head>
<body>

<%!
	String toUpper(String name){
		return name.toUpperCase();
	}
%>

<%
	List<Student> students = new ArrayList<>();
	
	students.add(new Student(1, "Ahmed", 85.5f));
	students.add(new Student(2, "Mohamed", 92.0f));
	students.add(new Student(3, "Ali", 78.5f));
	students.add(new Student(4, "Omar", 88.0f));
	
	for(Student student: students){
		out.print("<h2> " +student.getId() +  "</h2>");
		out.print("<h2> " + toUpper(student.getName()) +  "</h2>");
		out.print("<h2> " +student.getGrade() +  "</h2>");
		out.print("</br>");
	}
%>


</body>
</html>
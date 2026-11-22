<%@page import="java.util.Date"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Current Date</title>

<style>
    body {
        margin: 0;
        padding: 0;
        font-family: Arial, sans-serif;
        background-color: #f4f6f8;

        display: flex;
        justify-content: center;
        align-items: center;

        height: 100vh;
    }

    .date-card {
        background-color: white;
        padding: 40px;
        width: 400px;

        text-align: center;

        border-radius: 12px;
        box-shadow: 0 5px 20px rgba(0, 0, 0, 0.15);
    }

    .date-title {
        font-size: 24px;
        font-weight: bold;
        color: #333;
        margin-bottom: 20px;
    }

    .date-value {
        font-size: 20px;
        color: #007bff;
        font-weight: bold;

        padding: 15px;
        background-color: #f0f7ff;
        border-radius: 8px;
    }
</style>

</head>

<body>

<%
    Date date = new Date();
%>

<div class="date-card">

    <div class="date-title">
        Current Date & Time
    </div>

    <div class="date-value">
        <%= date %>
    </div>

</div>

</body>
</html>
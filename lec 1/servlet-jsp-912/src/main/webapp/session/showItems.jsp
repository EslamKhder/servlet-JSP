```jsp
<%@page import="java.util.ArrayList"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Order Form</title>

<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }

    body {
        font-family: Arial, sans-serif;
        background: linear-gradient(135deg, #1e293b, #0f172a);
        min-height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        padding: 30px 15px;
    }

    .container {
        background: white;
        padding: 35px;
        width: 100%;
        max-width: 450px;
        border-radius: 15px;
        box-shadow: 0 10px 25px rgba(0, 0, 0, 0.3);
    }

    h2 {
        margin-bottom: 25px;
        color: #0f172a;
        text-align: center;
        font-size: 26px;
    }

    input[type="text"] {
        width: 100%;
        padding: 12px;
        border: 2px solid #cbd5e1;
        border-radius: 8px;
        font-size: 16px;
        margin-bottom: 15px;
        transition: 0.3s;
    }

    input[type="text"]:focus {
        border-color: #2563eb;
        outline: none;
        box-shadow: 0 0 8px rgba(37, 99, 235, 0.3);
    }

    input[type="submit"] {
        width: 100%;
        padding: 12px;
        background: #2563eb;
        color: white;
        border: none;
        border-radius: 8px;
        font-size: 16px;
        font-weight: bold;
        cursor: pointer;
        transition: 0.3s;
    }

    input[type="submit"]:hover {
        background: #1d4ed8;
        transform: translateY(-2px);
    }

    .books {
        margin-top: 30px;
        padding-top: 20px;
        border-top: 1px solid #e2e8f0;
    }

    .books h3 {
        color: #0f172a;
        margin-bottom: 15px;
        font-size: 20px;
    }

    .books ul {
        list-style: none;
    }

    .books li {
        background: #f1f5f9;
        color: #334155;
        padding: 12px 15px;
        margin-bottom: 10px;
        border-radius: 8px;
        border-left: 4px solid #2563eb;
        overflow-wrap: anywhere;
    }

    .empty-message {
        color: #64748b;
        background: #f8fafc;
        padding: 15px;
        text-align: center;
        border-radius: 8px;
    }

    @media (max-width: 480px) {
        .container {
            padding: 25px 20px;
        }

        h2 {
            font-size: 23px;
        }
    }
</style>

</head>

<body>

<%
    List<String> items = (List<String>) session.getAttribute("orders");

    if (items == null) {
        items = new ArrayList<>();
        session.setAttribute("orders", items);
    }

    String selectedItem = request.getParameter("item");

    if (selectedItem != null && !selectedItem.trim().isEmpty() &&
    		!items.contains(selectedItem)) {
        items.add(selectedItem.trim());
    }
%>

<div class="container">

    <h2>Book Order Form</h2>

    <form action="/servlet-jsp-912/session/showItems.jsp" method="get">
        <input type="text" name="item"
               placeholder="Enter your book name" required>

        <input type="submit" value="Add to My Items">
    </form>

    <div class="books">
        <h3>My Books</h3>

        <% if (!items.isEmpty()) { %>

            <ul>
                <% for (String item : items) { %>
                    <li><%= item %></li>
                <% } %>
            </ul>

        <% } else { %>

            <p class="empty-message">No items found yet.</p>

        <% } %>
    </div>

</div>

</body>
</html>
```
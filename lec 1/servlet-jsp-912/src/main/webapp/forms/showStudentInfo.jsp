```jsp
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Form Result</title>

<style>
    * {
        box-sizing: border-box;
    }

    body {
        margin: 0;
        padding: 40px 20px;
        font-family: Arial, sans-serif;
        background: linear-gradient(135deg, #667eea, #764ba2);
        min-height: 100vh;
        color: #333;
    }

    .container {
        max-width: 750px;
        margin: auto;
        background: #ffffff;
        padding: 30px;
        border-radius: 16px;
        box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
    }

    h1 {
        text-align: center;
        color: #5b4bba;
        margin-bottom: 25px;
    }

    h2 {
        font-size: 20px;
        color: #5b4bba;
        border-bottom: 2px solid #eee;
        padding-bottom: 10px;
        margin-top: 25px;
    }

    .info {
        display: flex;
        justify-content: space-between;
        gap: 20px;
        padding: 12px 15px;
        margin: 8px 0;
        background: #f7f8fc;
        border-radius: 8px;
        border-left: 4px solid #667eea;
    }

    .label {
        font-weight: bold;
        color: #555;
    }

    .value {
        color: #333;
        overflow-wrap: anywhere;
        text-align: right;
    }

    .vehicles {
        padding: 12px 15px;
        background: #f7f8fc;
        border-radius: 8px;
        margin: 8px 0;
    }

    .vehicle {
        display: inline-block;
        background: #667eea;
        color: white;
        padding: 6px 12px;
        margin: 4px;
        border-radius: 20px;
        font-size: 14px;
    }

    @media (max-width: 500px) {
        body {
            padding: 20px 10px;
        }

        .container {
            padding: 20px 15px;
        }

        .info {
            flex-direction: column;
            gap: 6px;
        }

        .value {
            text-align: left;
        }
    }
</style>
</head>

<body>

<div class="container">

    <h1>Form Submission Result</h1>

    <h2>EL Data (Expression Language)</h2>

    <div class="info">
        <span class="label">ID</span>
        <span class="value">${param.id}</span>
    </div>

    <div class="info">
        <span class="label">Name</span>
        <span class="value">${param.name}</span>
    </div>

    <div class="info">
        <span class="label">Password</span>
        <span class="value">${param.password}</span>
    </div>

    <div class="info">
        <span class="label">Address</span>
        <span class="value">${param.address}</span>
    </div>

    <div class="info">
        <span class="label">Age</span>
        <span class="value">${param.age}</span>
    </div>

    <div class="info">
        <span class="label">Favorite Language</span>
        <span class="value">${param.fav_language}</span>
    </div>

    <div class="info">
        <span class="label">Cars</span>
        <span class="value">${param.cars}</span>
    </div>

    <div class="info">
        <span class="label">Vehicles</span>
        <span class="value">${paramValues.vehicle}</span>
    </div>

    <div class="info">
        <span class="label">Date</span>
        <span class="value">${param.date}</span>
    </div>

    <h2>Java Servlet Request Data (JSP Scriptlets)</h2>

    <%
        String idParam = request.getParameter("id");
        String ageParam = request.getParameter("age");

        int id = (idParam != null && !idParam.isEmpty())
                ? Integer.parseInt(idParam) : 0;

        String name = request.getParameter("name");
        String password = request.getParameter("password");
        String address = request.getParameter("address");

        Float age = (ageParam != null && !ageParam.isEmpty())
                ? Float.parseFloat(ageParam) : null;

        String fav_language = request.getParameter("fav_language");
        String cars = request.getParameter("cars");
        String[] vehicles = request.getParameterValues("vehicle");
        String date = request.getParameter("date");
    %>

    <div class="info">
        <span class="label">ID</span>
        <span class="value"><%= id %></span>
    </div>

    <div class="info">
        <span class="label">Name</span>
        <span class="value"><%= name != null ? name : "" %></span>
    </div>

    <div class="info">
        <span class="label">Password</span>
        <span class="value">Received</span>
    </div>

    <div class="info">
        <span class="label">Address</span>
        <span class="value"><%= address != null ? address : "" %></span>
    </div>

    <div class="info">
        <span class="label">Age</span>
        <span class="value"><%= age != null ? age : "" %></span>
    </div>

    <div class="info">
        <span class="label">Favorite Language</span>
        <span class="value"><%= fav_language != null ? fav_language : "" %></span>
    </div>

    <div class="info">
        <span class="label">Cars</span>
        <span class="value"><%= cars != null ? cars : "" %></span>
    </div>

    <div class="vehicles">
        <span class="label">Vehicles:</span>

        <%
            if (vehicles != null) {
                for (String vehicle : vehicles) {
        %>
                    <span class="vehicle"><%= vehicle %></span>
        <%
                }
            }
        %>
    </div>

    <div class="info">
        <span class="label">Date</span>
        <span class="value"><%= date != null ? date : "" %></span>
    </div>

</div>

</body>
</html>
```
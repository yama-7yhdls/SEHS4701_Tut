<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>EJB Sum Result</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            margin: 0;
            background-color: #f0f2f5;
        }
        .container {
            background-color: white;
            padding: 40px;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            width: 340px;
            text-align: center;
        }
        h2 { color: #333; margin-bottom: 6px; }
        .subtitle { color: #888; font-size: 13px; margin-bottom: 24px; }
        .result-box {
            background-color: #f3e5f5;
            border: 1px solid #7b1fa2;
            border-radius: 6px;
            padding: 20px;
            margin-bottom: 24px;
        }
        .expression { font-size: 18px; color: #555; margin-bottom: 10px; }
        .sum { font-size: 36px; font-weight: bold; color: #6a1b9a; }
        .error { color: #c0392b; font-size: 16px; margin-bottom: 24px; }
        a {
            display: inline-block;
            padding: 10px 24px;
            background-color: #7b1fa2;
            color: white;
            text-decoration: none;
            border-radius: 4px;
            font-size: 15px;
        }
        a:hover { background-color: #6a1b9a; }
    </style>
</head>
<body>
    <div class="container">
        <h2>Result</h2>
        <p class="subtitle">Returned by SumEJB.SumByEJB()</p>

        <%
            String error = (String)  request.getAttribute("error");
            Integer num1 = (Integer) request.getAttribute("num1");
            Integer num2 = (Integer) request.getAttribute("num2");
            Integer sum  = (Integer) request.getAttribute("sum");

            if (error != null) {
        %>
            <p class="error"><%= error %></p>
        <%
            } else {
        %>
            <div class="result-box">
                <div class="expression"><%= num1 %> + <%= num2 %> =</div>
                <div class="sum"><%= sum %></div>
            </div>
        <%
            }
        %>

        <a href="index.jsp">Calculate Again</a>
    </div>
</body>
</html>

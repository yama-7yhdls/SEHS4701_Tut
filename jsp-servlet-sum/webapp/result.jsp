<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Sum Result</title>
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
            width: 320px;
            text-align: center;
        }
        h2 { color: #333; margin-bottom: 24px; }
        .result-box {
            background-color: #e3f2fd;
            border: 1px solid #1976d2;
            border-radius: 6px;
            padding: 20px;
            margin-bottom: 24px;
        }
        .expression { font-size: 18px; color: #555; margin-bottom: 10px; }
        .sum { font-size: 32px; font-weight: bold; color: #1565c0; }
        .error { color: #c0392b; font-size: 16px; margin-bottom: 24px; }
        a {
            display: inline-block;
            padding: 10px 24px;
            background-color: #1976d2;
            color: white;
            text-decoration: none;
            border-radius: 4px;
            font-size: 15px;
        }
        a:hover { background-color: #1565c0; }
    </style>
</head>
<body>
    <div class="container">
        <h2>Result</h2>

        <%
            String error = (String) request.getAttribute("error");
            Double num1  = (Double) request.getAttribute("num1");
            Double num2  = (Double) request.getAttribute("num2");
            Double sum   = (Double) request.getAttribute("sum");

            if (error != null) {
        %>
            <p class="error"><%= error %></p>
        <%
            } else {
                // Format: show as integer when there is no fractional part
                String n1  = (num1 % 1 == 0) ? String.valueOf(num1.longValue()) : String.valueOf(num1);
                String n2  = (num2 % 1 == 0) ? String.valueOf(num2.longValue()) : String.valueOf(num2);
                String res = (sum  % 1 == 0) ? String.valueOf(sum.longValue())  : String.valueOf(sum);
        %>
            <div class="result-box">
                <div class="expression"><%= n1 %> + <%= n2 %> =</div>
                <div class="sum"><%= res %></div>
            </div>
        <%
            }
        %>

        <a href="index.jsp">Calculate Again</a>
    </div>
</body>
</html>

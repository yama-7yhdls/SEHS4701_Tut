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
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            width: 320px;
            text-align: center;
        }
        h2 {
            color: #333;
            margin-bottom: 24px;
        }
        .result-box {
            background-color: #f0f8f0;
            border: 1px solid #4CAF50;
            border-radius: 6px;
            padding: 20px;
            margin-bottom: 24px;
        }
        .expression {
            font-size: 18px;
            color: #555;
            margin-bottom: 10px;
        }
        .sum {
            font-size: 28px;
            font-weight: bold;
            color: #2e7d32;
        }
        .error {
            color: #c0392b;
            font-size: 16px;
        }
        a {
            display: inline-block;
            padding: 10px 24px;
            background-color: #4CAF50;
            color: white;
            text-decoration: none;
            border-radius: 4px;
            font-size: 15px;
        }
        a:hover {
            background-color: #45a049;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>Result</h2>
        <%
            String input1 = request.getParameter("num1");
            String input2 = request.getParameter("num2");

            if (input1 == null || input2 == null || input1.isEmpty() || input2.isEmpty()) {
        %>
            <p class="error">Error: Please provide both numbers.</p>
        <%
            } else {
                try {
                    double num1 = Double.parseDouble(input1);
                    double num2 = Double.parseDouble(input2);
                    double sum = num1 + num2;

                    String num1Str = (num1 == Math.floor(num1)) ? String.valueOf((long) num1) : String.valueOf(num1);
                    String num2Str = (num2 == Math.floor(num2)) ? String.valueOf((long) num2) : String.valueOf(num2);
                    String sumStr = (sum == Math.floor(sum)) ? String.valueOf((long) sum) : String.valueOf(sum);
        %>
            <div class="result-box">
                <div class="expression"><%= num1Str %> + <%= num2Str %> =</div>
                <div class="sum"><%= sumStr %></div>
            </div>
        <%
                } catch (NumberFormatException e) {
        %>
            <p class="error">Error: Invalid number format.</p>
        <%
                }
            }
        %>
        <a href="index.jsp">Calculate Again</a>
    </div>
</body>
</html>

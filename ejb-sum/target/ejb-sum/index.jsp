<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>EJB Sum Calculator</title>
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
        }
        h2 { text-align: center; color: #333; margin-bottom: 6px; }
        .subtitle { text-align: center; color: #888; font-size: 13px; margin-bottom: 24px; }
        label { display: block; margin-bottom: 6px; color: #555; font-weight: bold; }
        input[type="number"] {
            width: 100%;
            padding: 10px;
            margin-bottom: 16px;
            border: 1px solid #ccc;
            border-radius: 4px;
            box-sizing: border-box;
            font-size: 16px;
        }
        input[type="submit"] {
            width: 100%;
            padding: 12px;
            background-color: #7b1fa2;
            color: white;
            border: none;
            border-radius: 4px;
            font-size: 16px;
            cursor: pointer;
        }
        input[type="submit"]:hover { background-color: #6a1b9a; }
    </style>
</head>
<body>
    <div class="container">
        <h2>EJB Sum Calculator</h2>
        <p class="subtitle">Calculated via Stateless Session Bean</p>
        <%-- POST to /sum → SumServlet → SumEJB.SumByEJB() --%>
        <form action="sum" method="post">
            <label for="num1">Number 1:</label>
            <input type="number" id="num1" name="num1" required>

            <label for="num2">Number 2:</label>
            <input type="number" id="num2" name="num2" required>

            <input type="submit" value="Calculate Sum">
        </form>
    </div>
</body>
</html>

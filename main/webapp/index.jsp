<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<html>
<head>
    <title>Inventory Management</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background: #f2f2f2;
        }

        .container {
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            height: 100vh;
            text-align: center;
        }

        h2 {
            margin-bottom: 30px;
            font-size: 32px;
            color: #333;
        }

        .button-boxes {
            display: flex;
            gap: 40px;
        }

        .box {
            background-color: white;
            border: 1px solid #ccc;
            padding: 30px 40px;
            border-radius: 12px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }

        .box a {
            text-decoration: none;
            padding: 12px 24px;
            background-color: #007BFF;
            color: white;
            font-weight: bold;
            border-radius: 6px;
            transition: background-color 0.3s ease;
        }

        .box a:hover {
            background-color: #0056b3;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>Welcome to the Inventory Management System</h2>
        <div class="button-boxes">
            
            <div class="box">
                <a href="addProduct.jsp">Add Product</a>
            </div>
            <div class="box">
                <a href="view">View Products</a>
            </div>
        </div>
    </div>
</body>
</html>


<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<html>
<head>
    <title>Add Product</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f0f2f5;
            margin: 0;
            padding: 0;
        }

        .form-container {
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .form-box {
            background-color: #fff;
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 8px 16px rgba(0, 0, 0, 0.1);
            width: 300px;
        }

        h2 {
            text-align: center;
            margin-bottom: 20px;
            color: #333;
        }

        form {
            display: flex;
            flex-direction: column;
        }

        input[type="text"],
        input[type="number"] {
            padding: 10px;
            margin-bottom: 15px;
            border: 1px solid #ccc;
            border-radius: 6px;
            font-size: 16px;
        }

        input[type="submit"] {
            padding: 12px;
            background-color: #28a745;
            color: white;
            border: none;
            font-weight: bold;
            border-radius: 6px;
            cursor: pointer;
            font-size: 16px;
        }

        input[type="submit"]:hover {
            background-color: #218838;
        }

        .message {
            text-align: center;
            margin-top: 15px;
            font-weight: bold;
            font-size: 14px;
        }

        .message.success {
            color: green;
        }

        .message.error {
            color: red;
        }
        .view{
       		 display: block;
            text-align: center;
            margin-top: 15px;
        }
        .view a {
            text-decoration: none;
            color: white;
            background-color: #007BFF;
            padding: 10px 16px;
            border-radius: 6px;
            font-weight: bold;
            transition: background-color 0.3s ease;
        }
        
    </style>
</head>
<body>
    <div class="form-container">
        <div class="form-box">
            <h2>Add Product</h2>
            <form action="add" method="post">
                <input type="text" name="name" placeholder="Product Name" required>
                <input type="number" name="quantity" placeholder="Quantity" required>
                <input type="text" name="price" placeholder="Price" required>
                <input type="submit" value="Add Product">
            </form>
             <div class="view">
            <a href="view">View Products</a>
       		 </div>

            <%-- Message display --%>
            <%
                String msg = (String) request.getAttribute("message");
                if (msg != null) {
                    boolean success = msg.toLowerCase().contains("success");
            %>
                <div class="message <%= success ? "success" : "error" %>">
                    <%= msg %>
                </div>
            <% } %>
        </div>
    </div>
</body>
</html>

<%@ page import="com.inventory.model.Product" %>
<%
    Product product = (Product) request.getAttribute("product");
%>
<html>
<head>
    <title>Update Product</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f2f2f2;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }

        .form-box {
            background: #fff;
            padding: 30px 40px;
            border-radius: 10px;
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
            width: 100%;
            max-width: 400px;
        }

        h2 {
            text-align: center;
            color: #333;
            margin-bottom: 25px;
        }

        form {
            display: flex;
            flex-direction: column;
        }

        label {
            margin-bottom: 5px;
            font-weight: bold;
            color: #333;
        }

        input[type="text"], input[type="number"] {
            padding: 10px;
            margin-bottom: 20px;
            border: 1px solid #ccc;
            border-radius: 6px;
            font-size: 14px;
        }

        input[type="submit"] {
            padding: 10px;
            background-color: #007BFF;
            color: white;
            border: none;
            border-radius: 6px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        input[type="submit"]:hover {
            background-color: #0056b3;
        }
        .view{
       		 display: block;
            text-align: center;
            margin-top: 15px;
        }
        .view a {
            text-decoration: none;
            color: white;
            background-color: #28a745;
            padding: 10px 16px;
            border-radius: 6px;
            font-weight: bold;
            transition: background-color 0.3s ease;
        }
    </style>
</head>
<body>
    <div class="form-box">
        <h2>Update Product</h2>
        <form action="update" method="post">
            <input type="hidden" name="id" value="<%= product.getId() %>">
            
            <label for="name">Name:</label>
            <input type="text" name="name" id="name" value="<%= product.getName() %>">

            <label for="quantity">Quantity:</label>
            <input type="number" name="quantity" id="quantity" value="<%= product.getQuantity() %>">

            <label for="price">Price:</label>
            <input type="text" name="price" id="price" value="<%= product.getPrice() %>">

            <input type="submit" value="Update">
             <div class="view">
            <a href="view">View Products</a>
       		 </div>
        </form>
    </div>
</body>
</html>

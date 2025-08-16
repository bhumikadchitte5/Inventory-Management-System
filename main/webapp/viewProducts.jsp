<%@ page import="java.util.*, com.inventory.model.Product" %>
<%
    List<Product> list = (List<Product>) request.getAttribute("productList");
%>
<html>
<head>
    <title>Products</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f9f9f9;
            margin: 0;
            padding: 0;
        }

        .container {
            width: 90%;
            max-width: 900px;
            margin: 60px auto;
            background: white;
            padding: 30px 40px;
            border-radius: 10px;
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
        }

        h2 {
            text-align: center;
            color: #333;
            margin-bottom: 30px;
        }

        .add-link {
            display: block;
            text-align: right;
            margin-bottom: 15px;
        }

        .add-link a {
            text-decoration: none;
            color: white;
            background-color: #28a745;
            padding: 10px 16px;
            border-radius: 6px;
            font-weight: bold;
            transition: background-color 0.3s ease;
        }

        .add-link a:hover {
            background-color: #218838;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            text-align: center;
        }

        th, td {
            padding: 12px 15px;
            border-bottom: 1px solid #ddd;
        }

        th {
            background-color: #007BFF;
            color: white;
        }

        tr:hover {
            background-color: #f1f1f1;
        }

        .action-links a {
            text-decoration: none;
            margin: 0 8px;
            padding: 6px 12px;
            border-radius: 4px;
            font-weight: bold;
        }

        .action-links a:first-child {
            background-color: #ffc107;
            color: #000;
        }

        .action-links a:last-child {
            background-color: #dc3545;
            color: white;
        }

        .action-links a:hover {
            opacity: 0.85;
        }
        
         .back {
            display: block;
            text-align: center;
            margin-top: 15px;
        }

        .back a {
            text-decoration: none;
            color: white;
            background-color: #007BFF;
            padding: 10px 16px;
            border-radius: 6px;
            font-weight: bold;
            transition: background-color 0.3s ease;
        }

        .back a:hover {
            background-color: #007BF1;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>Product List</h2>
        <div class="add-link">
            <a href="addProduct.jsp">+ Add New Product</a>
        </div>
        <table>
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Qty</th>
                <th>Price</th>
                <th>Actions</th>
            </tr>
            <%
                for(Product p : list){
            %>
            <tr>
                <td><%= p.getId() %></td>
                <td><%= p.getName() %></td>
                <td><%= p.getQuantity() %></td>
                <td><%= p.getPrice() %></td>
                <td class="action-links">
                    <a href="edit?id=<%= p.getId() %>">Edit</a>
                    <a href="delete?id=<%= p.getId() %>">Delete</a>
                </td>
            </tr>
            <% } %>
        </table>
        <div class="back">
            <a href="index.jsp">Go Back</a>
        </div>
    </div>
</body>
</html>

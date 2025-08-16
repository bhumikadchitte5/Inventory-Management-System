package com.inventory.servlet;
import com.inventory.dao.ProductDAO;
import com.inventory.model.Product;
import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@SuppressWarnings("serial")
public class UpdateProductServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        int id = Integer.parseInt(req.getParameter("id"));
        String name = req.getParameter("name");
        int quantity = Integer.parseInt(req.getParameter("quantity"));
        double price = Double.parseDouble(req.getParameter("price"));

        Product p = new Product(id, name, quantity, price);
        ProductDAO dao = new ProductDAO();
        try {
            dao.updateProduct(p);
        } catch (Exception e) { e.printStackTrace(); }
        resp.sendRedirect("view");
    }
}

package com.inventory.servlet;
import com.inventory.dao.ProductDAO;
import com.inventory.model.Product;
import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@SuppressWarnings("serial")
public class EditProductServlet extends HttpServlet {
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        int id = Integer.parseInt(req.getParameter("id"));
        ProductDAO dao = new ProductDAO();
        try {
            Product p = dao.getProduct(id);
            req.setAttribute("product", p);
            req.getRequestDispatcher("updateProduct.jsp").forward(req, resp);
        } catch (Exception e) { e.printStackTrace(); }
    }
}

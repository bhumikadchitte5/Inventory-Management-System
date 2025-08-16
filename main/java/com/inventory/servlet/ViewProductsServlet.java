package com.inventory.servlet;
import com.inventory.dao.ProductDAO;
import com.inventory.model.Product;
import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@SuppressWarnings("serial")
public class ViewProductsServlet extends HttpServlet {
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        ProductDAO dao = new ProductDAO();
        try {
            List<Product> list = dao.getAllProducts();
            req.setAttribute("productList", list);
            req.getRequestDispatcher("viewProducts.jsp").forward(req, resp);
        } catch (Exception e) { e.printStackTrace(); }
    }
}

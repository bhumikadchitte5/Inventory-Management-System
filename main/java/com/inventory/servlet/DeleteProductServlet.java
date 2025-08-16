package com.inventory.servlet;
import com.inventory.dao.ProductDAO;
import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@SuppressWarnings("serial")
public class DeleteProductServlet extends HttpServlet {
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        int id = Integer.parseInt(req.getParameter("id"));
        ProductDAO dao = new ProductDAO();
        try {
            dao.deleteProduct(id);
        } catch (Exception e) { e.printStackTrace(); }
        resp.sendRedirect("view");
    }
}

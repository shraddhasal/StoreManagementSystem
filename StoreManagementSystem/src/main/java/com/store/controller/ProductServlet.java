package com.store.controller;

import java.io.IOException;

import com.store.dao.ProductDAO;
import com.store.model.Product;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/ProductServlet")
public class ProductServlet extends HttpServlet {

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
	        throws ServletException, IOException {

	    String id = request.getParameter("productId");
	    String name = request.getParameter("name");
	    double price = Double.parseDouble(request.getParameter("price"));
	    int quantity = Integer.parseInt(request.getParameter("quantity"));

	    ProductDAO dao = new ProductDAO();
	    Product p = new Product();
	    p.setName(name);
	    p.setPrice(price);
	    p.setQuantity(quantity);

	    if (id == null || id.isEmpty()) {
	        // ADD PRODUCT
	        dao.addProduct(p);
	        response.sendRedirect(
	            request.getContextPath() +
	            "/jsp/admin/products.jsp?added=1"
	        );
	    } else {
	        // UPDATE PRODUCT
	        p.setProductId(Integer.parseInt(id));
	        dao.updateProduct(p);

	        response.sendRedirect(
	            request.getContextPath() +
	            "/jsp/admin/products.jsp?msg=updated"
	        );
	    }


	}

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));

        ProductDAO dao = new ProductDAO();
        dao.deleteProduct(id);

        response.sendRedirect(request.getContextPath() + "/jsp/admin/products.jsp");
    }
}

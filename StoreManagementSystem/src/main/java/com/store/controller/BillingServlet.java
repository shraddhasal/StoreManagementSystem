package com.store.controller;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import com.store.dao.OrderDAO;
import com.store.dao.ProductDAO;
import com.store.model.CartItem;
import com.store.model.Product;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/BillingServlet")
public class BillingServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession();
        String action = req.getParameter("action");

        List<CartItem> cart =
            (List<CartItem>) session.getAttribute("cart");

        if (cart == null) {
            cart = new ArrayList<>();
        }

        if ("add".equals(action)) {
            int productId = Integer.parseInt(req.getParameter("productId"));
            int qty = Integer.parseInt(req.getParameter("qty"));

            ProductDAO pdao = new ProductDAO();
            Product p = pdao.getProductById(productId);

            cart.add(new CartItem(p, qty));
            session.setAttribute("cart", cart);

            res.sendRedirect("jsp/user/billing.jsp?customerId="
                    + req.getParameter("customerId"));
        }

        else if ("generate".equals(action)) {

            int customerId = Integer.parseInt(req.getParameter("customerId"));

            double total = 0;
            for (CartItem item : cart) {
                total += item.getProduct().getPrice() * item.getQty();
            }

            OrderDAO orderDAO = new OrderDAO();
            ProductDAO productDAO = new ProductDAO();

            int orderId = orderDAO.createOrder(customerId, total);

            for (CartItem item : cart) {

                int productId = item.getProduct().getProductId();
                int qty = item.getQty();
                double price = item.getProduct().getPrice();

                orderDAO.addOrderItem(orderId, productId, qty, price);

                // 🔥 THIS LINE UPDATES DB QUANTITY
                productDAO.reduceQuantity(productId, qty);
            }

            session.removeAttribute("cart");

            res.sendRedirect(req.getContextPath()
                    + "/jsp/user/customers.jsp?bill=success");
        }

    }
}

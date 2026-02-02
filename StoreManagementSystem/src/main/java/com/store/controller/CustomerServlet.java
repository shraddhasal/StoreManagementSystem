package com.store.controller;

import com.store.dao.CustomerDAO;
import com.store.model.Customer;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/CustomerServlet")
public class CustomerServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String action = req.getParameter("action");
        CustomerDAO dao = new CustomerDAO();

        if ("add".equals(action)) {
            Customer c = new Customer();
            c.setName(req.getParameter("name"));
            c.setEmail(req.getParameter("email"));
            c.setPhone(req.getParameter("phone"));
            dao.addCustomer(c);

        } else if ("update".equals(action)) {
            Customer c = new Customer();
            c.setCustomerId(Integer.parseInt(req.getParameter("id")));
            c.setName(req.getParameter("name"));
            c.setEmail(req.getParameter("email"));
            c.setPhone(req.getParameter("phone"));
            dao.updateCustomer(c);

        } else if ("delete".equals(action)) {
            int id = Integer.parseInt(req.getParameter("id"));
            dao.deleteCustomer(id);
        }

        res.sendRedirect(req.getContextPath() + "/jsp/user/customers.jsp");
    }
}

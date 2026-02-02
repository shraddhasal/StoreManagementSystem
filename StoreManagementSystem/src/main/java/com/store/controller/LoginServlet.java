package com.store.controller;

import java.io.IOException;

import com.store.dao.StaffDAO;
import com.store.dao.UserDAO;
import com.store.model.Staff;
import com.store.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

    	String email = request.getParameter("username"); // input name is username
    	String password = request.getParameter("password");
    	String role = request.getParameter("role");

    	HttpSession session = request.getSession();

    	if ("admin".equals(role)) {

    	    UserDAO userDAO = new UserDAO();
    	    User admin = userDAO.login(email, password, "admin");

    	    if (admin != null) {
    	        session.setAttribute("user", admin);
    	        session.setAttribute("userRole", "admin");
    	        response.sendRedirect(request.getContextPath() + "/jsp/admin/Admindashboard.jsp");
    	        return;
    	    }

    	} else if ("staff".equals(role)) {

    	    StaffDAO staffDAO = new StaffDAO();
    	    Staff staff = staffDAO.loginStaff(email, password);

    	    if (staff != null) {
    	        session.setAttribute("user", staff);
    	        session.setAttribute("userRole", "staff");
    	        response.sendRedirect(request.getContextPath() + "/jsp/user/dashboard.jsp");
    	        return;
    	    }
    	}

    	// ❌ login failed
    	response.sendRedirect(request.getContextPath() + "/jsp/user/login.jsp?error=invalid");

    }
}

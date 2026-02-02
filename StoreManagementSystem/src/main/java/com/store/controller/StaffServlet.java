package com.store.controller;

import java.io.IOException;

import com.store.dao.StaffDAO;
import com.store.model.Staff;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/StaffServlet")
public class StaffServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String staffId = request.getParameter("staffId");

        Staff s = new Staff();
        s.setName(request.getParameter("name"));
        s.setEmail(request.getParameter("email"));
        s.setPassword(request.getParameter("password"));
        s.setPhone(request.getParameter("phone"));
        s.setRole(request.getParameter("role"));     // admin / staff
        s.setStatus(request.getParameter("status")); // active / inactive

        StaffDAO dao = new StaffDAO();

        // ========== ADD STAFF ==========
        if (staffId == null || staffId.isEmpty()) {

            // default values if not sent from UI
            if (s.getRole() == null || s.getRole().isEmpty()) {
                s.setRole("staff");
            }
            if (s.getStatus() == null || s.getStatus().isEmpty()) {
                s.setStatus("active");
            }

            dao.addStaff(s);

            response.sendRedirect(
                request.getContextPath() +
                "/jsp/admin/staff.jsp?msg=added"
            );
        }
        // ========== UPDATE STAFF ==========
        else {
            s.setStaffId(Integer.parseInt(staffId));
            dao.updateStaff(s);

            response.sendRedirect(
                request.getContextPath() +
                "/jsp/admin/staff.jsp?msg=updated"
            );
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // ========== DELETE STAFF ==========
        int id = Integer.parseInt(request.getParameter("id"));

        StaffDAO dao = new StaffDAO();
        dao.deleteStaff(id);

        response.sendRedirect(
            request.getContextPath() +
            "/jsp/admin/staff.jsp?msg=deleted"
        );
    }
}

<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.store.dao.DashboardDAO" %>
<%
    // ===== SESSION CHECK (ADMIN ONLY) =====
    if (session == null || session.getAttribute("user") == null) {
        response.sendRedirect(request.getContextPath() + "/jsp/user/login.jsp");
        return;
    }

DashboardDAO dao = new DashboardDAO();

int totalProducts = dao.getTotalProducts();
int totalStaff = dao.getTotalStaff();
int totalCustomers = dao.getTotalCustomers();
int totalOrders = dao.getTotalOrders();
double totalRevenue = dao.getTotalRevenue();
double todaySales = dao.getTodaySales();
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard | StoreMS</title>

<!-- Font Awesome -->
<link rel="stylesheet"
      href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

<style>
/* ===== RESET ===== */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Segoe UI', Arial, sans-serif;
}

/* ===== LAYOUT ===== */
body {
    display: flex;
    height: 100vh;
    background: #f1f5f9;
}

/* ===== SIDEBAR ===== */
.sidebar {
    width: 260px;
    background: #0a1f44;
    color: #fff;
    padding-top: 20px;
}

.sidebar .brand {
    text-align: center;
    font-size: 22px;
    font-weight: bold;
    margin-bottom: 30px;
}

.sidebar a {
    display: flex;
    align-items: center;
    padding: 15px 22px;
    color: #cbd5e1;
    text-decoration: none;
    font-size: 15px;
}

.sidebar a i {
    margin-right: 12px;
    font-size: 16px;
}

.sidebar a:hover,
.sidebar a.active {
    background: #1e88e5;
    color: #fff;
}

/* ===== MAIN CONTENT ===== */
.main {
    flex: 1;
    padding: 30px;
}

/* ===== TOP BAR ===== */
.topbar {
    background: #ffffff;
    padding: 18px 25px;
    border-radius: 12px;
    box-shadow: 0 4px 14px rgba(0,0,0,0.1);
    display: flex;
    justify-content: space-between;
    align-items: center;
}

.topbar h2 {
    color: #0a1f44;
}

.logout {
    text-decoration: none;
    color: #dc2626;
    font-weight: 500;
}

/* ===== DASHBOARD CARDS ===== */
.cards {
    margin-top: 30px;
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 20px;
}

.card {
    background: #ffffff;
    padding: 28px;
    border-radius: 14px;
    box-shadow: 0 10px 25px rgba(0,0,0,0.12);
    text-align: center;
    transition: all 0.3s ease;   /* 👈 important */
    cursor: pointer;
}
.card:hover {
    transform: translateY(-8px);                 /* lift up */
    box-shadow: 0 18px 40px rgba(30,136,229,0.25); /* glow shadow */
}

.card i {
    font-size: 34px;
    color: #1e88e5;
    margin-bottom: 12px;
}

.card h3 {
    margin-bottom: 6px;
    color: #0a1f44;
}

.card p {
    color: #555;
}

/* ===== FOOTER ===== */
.footer {
    margin-top: 25px;
    text-align: center;
    color: #777;
    font-size: 14px;
}
</style>

</head>
<body>
<!-- INCLUDE COMMON SIDEBAR -->
<jsp:include page="admin-sidebar.jsp" />

<!-- ===== MAIN CONTENT ===== -->
<div class="main">

    <!-- TOP BAR -->
    <div class="topbar">
        <h2>Admin Dashboard</h2>
        <a href="<%= request.getContextPath() %>/logout" class="logout">
        
            <i class="fa-solid fa-right-from-bracket"></i> Logout
        </a>
    </div>

    <!-- DASHBOARD CARDS -->
    <div class="cards">

    <div class="card"
         onclick="location.href='<%=request.getContextPath()%>/jsp/admin/products.jsp'">
        <i class="fa-solid fa-box"></i>
        <h3>Total Products</h3>
        <p><%= totalProducts %></p>
    </div>

    <div class="card"
         onclick="location.href='<%=request.getContextPath()%>/jsp/admin/staff.jsp'">
        <i class="fa-solid fa-users"></i>
        <h3>Total Staff</h3>
        <p><%= totalStaff %></p>
    </div>

    <div class="card"
         onclick="location.href='<%=request.getContextPath()%>/jsp/admin/customers.jsp'">
        <i class="fa-solid fa-user-group"></i>
        <h3>Total Customers</h3>
        <p><%= totalCustomers %></p>
    </div>

    <div class="card"
         onclick="location.href='<%=request.getContextPath()%>/jsp/admin/orders.jsp'">
        <i class="fa-solid fa-cart-shopping"></i>
        <h3>Total Orders</h3>
        <p><%= totalOrders %></p>
    </div>

    <div class="card"
         onclick="location.href='<%=request.getContextPath()%>/jsp/admin/reports.jsp'">
        <i class="fa-solid fa-chart-line"></i>
        <h3>Total Revenue</h3>
        <p>₹ <%= totalRevenue %></p>
    </div>

    <div class="card"
         onclick="location.href='<%=request.getContextPath()%>/jsp/admin/reports.jsp'">
        <i class="fa-solid fa-calendar-day"></i>
        <h3>Today Sales</h3>
        <p>₹ <%= todaySales %></p>
    </div>

</div>
    

    <div class="footer">
        © 2026 Store Management System | Admin Panel
    </div>

</div>

</body>
</html>

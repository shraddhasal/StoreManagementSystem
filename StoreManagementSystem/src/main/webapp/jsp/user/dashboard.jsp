<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
 <%@ page import="com.store.dao.ProductDAO" %>
    
<%@ page import="com.store.dao.*" %>

<%
ProductDAO pdao = new ProductDAO();
CustomerDAO cdao = new CustomerDAO();
OrderDAO odao = new OrderDAO();
ProductDAO productDAO = new ProductDAO();

int productCount = pdao.getProductCount();
int customerCount = cdao.getCustomerCount();
int orderCount = odao.getOrderCount();
int billingCount = odao.getBillingCount();
int lowStockCount = productDAO.getLowStockCount();

int totalProducts = pdao.getTotalProductCount();
int lowStock = pdao.getLowStockCount(5);   // limit = 5
int healthyStock = totalProducts - lowStock;

int stockPercent = 0;
if (totalProducts > 0) {
    stockPercent = (healthyStock * 100) / totalProducts;
}


%>


<%
if (session == null || session.getAttribute("userRole") == null
    || !"staff".equals(session.getAttribute("userRole"))) {
    response.sendRedirect(request.getContextPath() + "/jsp/user/login.jsp");
    return;
}
%>


<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Staff Dashboard | StoreMS</title>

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
    background: #f1f5f9;
}

/* ===== MAIN CONTENT ===== */
.main {
    margin-left: 240px;   /* SAME AS SIDEBAR WIDTH */
    padding: 30px;
}

/* ===== TOP BAR ===== */
.topbar {
    background: #ffffff;
    padding: 15px 25px;
    border-radius: 10px;
    box-shadow: 0 4px 12px rgba(0,0,0,0.1);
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

.low-stock-card {
    background: #fff7ed;
    color: #9a3412;
    border-left: 6px solid #f97316;
    padding: 16px 20px;
    border-radius: 12px;
    font-weight: 600;
    margin-top: 20px;
    box-shadow: 0 8px 20px rgba(0,0,0,0.08);
}

.low-stock-card span {
    float: right;
    background: #f97316;
    color: white;
    padding: 4px 10px;
    border-radius: 20px;
    font-size: 14px;
}
.low-stock-card {
    background: #fff7ed;
    border-left: 6px solid #f97316;
}

.low-stock-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
}

.low-stock-header h3 {
    margin: 0;
    color: #9a3412;
}

.low-stock-header p {
    margin: 4px 0 0;
    font-size: 14px;
    color: #92400e;
}

.low-stock-count {
    background: #f97316;
    color: #fff;
    padding: 6px 14px;
    border-radius: 20px;
    font-size: 14px;
    font-weight: 600;
}

.low-stock-body {
    margin-top: 15px;
}

.low-stock-body p {
    font-size: 14px;
    color: #7c2d12;
    margin-bottom: 12px;
}

.low-stock-btn {
    display: inline-block;
    padding: 8px 14px;
    background: #f97316;
    color: #fff;
    text-decoration: none;
    border-radius: 8px;
    font-size: 14px;
}

.low-stock-btn:hover {
    background: #ea580c;
}
/* ===== DASHBOARD CARD BASE ===== */
.dashboard-card {
    background: #ffffff;
    border-radius: 16px;
    padding: 22px;
    box-shadow: 0 12px 28px rgba(0,0,0,0.08);
    transition: transform .2s ease, box-shadow .2s ease;
}

.dashboard-card:hover {
    transform: translateY(-3px);
    box-shadow: 0 16px 35px rgba(0,0,0,0.12);
}

.card-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
}

.card-header h3 {
    margin: 0;
    font-size: 18px;
}

.card-subtitle {
    margin-top: 6px;
    font-size: 14px;
    opacity: 0.85;
}

.card-count {
    padding: 6px 14px;
    border-radius: 20px;
    font-size: 14px;
    font-weight: 600;
}

.card-action {
    margin-top: 15px;
}

.card-action a {
    font-size: 14px;
    font-weight: 500;
    text-decoration: none;
}

.products-card {
    border-left: 6px solid #2563eb;
}

.products-card h3,
.products-card a {
    color: #1e40af;
}

.products-card .card-count {
    background: #2563eb;
    color: #fff;
}
.customers-card {
    border-left: 6px solid #16a34a;
}

.customers-card h3,
.customers-card a {
    color: #166534;
}

.customers-card .card-count {
    background: #16a34a;
    color: #fff;
}

.orders-card {
    border-left: 6px solid #f59e0b;
}

.orders-card h3,
.orders-card a {
    color: #92400e;
}

.orders-card .card-count {
    background: #f59e0b;
    color: #fff;
}
.billing-card {
    border-left: 6px solid #7c3aed;
}

.billing-card h3,
.billing-card a {
    color: #5b21b6;
}

.billing-card .card-count {
    background: #7c3aed;
    color: #fff;
}
.dashboard-grid {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 24px;
    margin-top: 20px;
}

/* Base card */
.dashboard-card {
    background: #ffffff;
    border-radius: 14px;
    padding: 22px;
    box-shadow: 0 10px 25px rgba(0,0,0,0.08);
    position: relative;
    min-height: 140px;
}

/* Count badge */
.card-count {
    position: absolute;
    top: 20px;
    right: 20px;
    background: #2563eb;
    color: #fff;
    padding: 6px 12px;
    border-radius: 999px;
    font-size: 13px;
    font-weight: 600;
}
.stock-bar {
    width: 100%;
    height: 10px;
    background: #e5e7eb;
    border-radius: 20px;
    overflow: hidden;
    margin-top: 12px;
}

.stock-fill {
    height: 100%;
    background: linear-gradient(90deg, #22c55e, #3b82f6);
    border-radius: 20px;
    transition: width 0.5s ease;
}


</style>

</head>
<body>

<!-- ===== COMMON STAFF SIDEBAR ===== -->
<jsp:include page="staff-sidebar.jsp" />

<!-- ===== MAIN ===== -->
<div class="main">

    <!-- TOP BAR -->
    <div class="topbar">
        <h2>Staff Dashboard</h2>
        <a href="<%= request.getContextPath() %>/logout.jsp" class="logout">
            <i class="fa-solid fa-right-from-bracket"></i> Logout
        </a>
    </div>

    <!-- DASHBOARD CARDS -->
    <div class="dashboard-grid">

        <div class="dashboard-card products-card">
    <div class="card-header">
        <h3>📦 Products</h3>
        <span class="card-count"><%= productCount %></span>
    </div>
    <p class="card-subtitle">Manage product stock</p>

    <div class="card-action">
        <a href="<%=request.getContextPath()%>/jsp/user/products.jsp">View Products →</a>
    </div>
    
    <div class="stock-bar">
    <div class="stock-fill" style="width:<%= stockPercent %>%"></div>
</div>

<p style="margin-top:8px; font-weight:600; color:#16a34a;">
    <%= stockPercent %>% stock healthy
</p>
    
</div>
        
     	
     	<div class="card low-stock-card">
    <div class="low-stock-header">
        <div>
            <h3>⚠ Low Stock Alert</h3>
            <p>Some products are running low</p>
        </div>

        <span class="low-stock-count">
            <%= lowStockCount %> item(s)
        </span>
    </div>

    <div class="low-stock-body">
        <p>Please restock these products to avoid order issues.</p>

        <a href="<%=request.getContextPath()%>/jsp/user/products.jsp?filter=lowstock"
           class="low-stock-btn">
            View Low Stock Products →
        </a>
    </div>
</div>
     	
        

        <div class="dashboard-card customers-card">
    <div class="card-header">
        <h3>👥 Customers</h3>
        <span class="card-count"><%= customerCount %></span>
    </div>
    <p class="card-subtitle">Customer information</p>

    <div class="card-action">
        <a href="<%=request.getContextPath()%>/jsp/user/customers.jsp">View Customers →</a>
    </div>
</div>
        

        <div class="dashboard-card orders-card">
    <div class="card-header">
        <h3>🛒 Orders</h3>
        <span class="card-count"><%= orderCount %></span>
    </div>
    <p class="card-subtitle">View all orders</p>

    <div class="card-action">
        <a href="<%=request.getContextPath()%>/jsp/user/orders.jsp">View Orders →</a>
    </div>
</div>
        

        <div class="dashboard-card billing-card">
    <div class="card-header">
        <h3>🧾 Billing</h3>
        <span class="card-count"><%= billingCount %></span>
    </div>
    <p class="card-subtitle">Create bills</p>

    <div class="card-action">
        <a href="<%=request.getContextPath()%>/jsp/user/billing.jsp">Go to Billing →</a>
    </div>
</div>
        
    </div>

</div>

</body>
</html>

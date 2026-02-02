<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!-- Font Awesome (needed for icons) -->
<link rel="stylesheet"
      href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

<style>
/* ===== STAFF SIDEBAR ===== */
.sidebar {
    position: fixed;
    top: 0;
    left: 0;
    width: 240px;
    height: 100vh;
    background: #0a1f44;
    color: #fff;
    padding-top: 20px;
    font-family: 'Segoe UI', Arial, sans-serif;
}

.sidebar .brand {
    text-align: center;
    font-size: 20px;
    font-weight: bold;
    margin-bottom: 30px;
}

.sidebar a {
    display: flex;
    align-items: center;
    padding: 14px 22px;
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
</style>

<div class="sidebar">

    <div class="brand">
        <i class="fa-solid fa-store"></i> StoreMS
    </div>

    <!-- Dashboard -->
    <a href="<%=request.getContextPath()%>/jsp/user/dashboard.jsp">
        <i class="fa-solid fa-gauge-high"></i> Dashboard
    </a>

    <!-- Products -->
    <a href="<%=request.getContextPath()%>/jsp/user/products.jsp">
        <i class="fa-solid fa-box"></i> Products
    </a>
    
    <!-- Orders -->
    <a href="<%=request.getContextPath()%>/jsp/user/orders.jsp">
        <i class="fa-solid fa-users"></i> Orders
    </a>

    <!-- Customers -->
    <a href="<%=request.getContextPath()%>/jsp/user/customers.jsp">
        <i class="fa-solid fa-users"></i> Customers
    </a>

    <!-- Billing -->
    <a href="<%=request.getContextPath()%>/jsp/user/billing.jsp">
        <i class="fa-solid fa-receipt"></i> Billing
    </a>

    <!-- Logout -->
   <a href="<%= request.getContextPath() %>/logout">
    <i class="fa-solid fa-right-from-bracket"></i> Logout
</a>
   

</div>

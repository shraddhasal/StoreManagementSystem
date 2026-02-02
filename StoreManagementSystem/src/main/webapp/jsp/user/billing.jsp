<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%@ page import="com.store.dao.ProductDAO" %>
<%@ page import="com.store.dao.OrderDAO" %>
<%@ page import="com.store.model.Order" %>

<%@ page import="com.store.model.Product" %>
<%@ page import="com.store.model.CartItem" %>

<%
    List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
    double grandTotal = 0;
%>


<%
    if (session == null || session.getAttribute("user") == null) {
        response.sendRedirect(request.getContextPath() + "/jsp/user/login.jsp");
        return;
    }

Integer customerId = null;
String cid = request.getParameter("customerId");

if (cid != null && !cid.isEmpty()) {
    customerId = Integer.parseInt(cid);
}


    ProductDAO pdao = new ProductDAO();
    List<Product> products = pdao.getAllProducts();
%>

<!DOCTYPE html>
<html>
<head>
<title>Billing | StoreMS</title>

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
    background: #f1f5f9;
    min-height: 100vh;
}

/* ===== SIDEBAR ===== */
.sidebar {
    width: 240px;
    background: #0a1f44;
    color: #fff;
    padding-top: 20px;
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
    padding: 14px 20px;
    color: #cbd5e1;
    text-decoration: none;
}

.sidebar a:hover,
.sidebar a.active {
    background: #1e88e5;
    color: #fff;
}

/* ===== MAIN ===== */
.main {
    margin-left: 240px;   /* ✅ THIS IS THE FIX */
    width: calc(100% - 240px);
    padding: 30px;
}


/* ===== CARD ===== */
.card {
    background: #ffffff;
    padding: 25px;
    border-radius: 14px;
    box-shadow: 0 10px 25px rgba(0,0,0,0.1);
    margin-bottom: 25px;
}

/* ===== FORM ===== */
.form-group {
    margin-bottom: 15px;
}

label {
    font-weight: 600;
    display: block;
    margin-bottom: 6px;
}

select, input {
    width: 100%;
    padding: 10px;
    border-radius: 6px;
    border: 1px solid #ccc;
}

.btn {
    background: #0a1f44;
    color: #fff;
    padding: 10px 18px;
    border: none;
    border-radius: 6px;
    cursor: pointer;
}

.btn:hover {
    background: #1e88e5;
}

/* ===== BILL ITEMS TABLE FIX ===== */
.bill-table {
    width: 100%;
    border-collapse: collapse;
}

.bill-table th {
    background: #0a1f44;
    color: #fff;
    padding: 12px;
    font-weight: 600;
    text-align: center;
}

.bill-table th:first-child,
.bill-table td:first-child {
    text-align: left;
    padding-left: 18px;
}

.bill-table td {
    padding: 12px;
    border-bottom: 1px solid #e5e7eb;
    text-align: center;
    color: #111827;
}

</style>
</head>

<body>

<jsp:include page="staff-sidebar.jsp" />


<!-- ===== MAIN CONTENT ===== -->
<div class="main">

	<% if (customerId == null) { %>

<h2 style="margin-bottom:20px;">All Customer Bills</h2>

<div class="card">
    <table style="width:100%; border-collapse:collapse;">
        <tr style="background:#0a1f44; color:#fff;">
            <th style="padding:10px;">Bill ID</th>
            <th>Customer</th>
            <th>Total</th>
            <th>Date</th>
            <th>Status</th>
        </tr>

        <%
            OrderDAO orderDAO = new OrderDAO();
            List<Order> bills = orderDAO.getAllOrders();

            for (Order o : bills) {
        %>
        <tr style="border-bottom:1px solid #ddd;">
            <td style="padding:10px;"><%= o.getOrderId() %></td>
            <td><%= o.getCustomerName() %></td>
            <td>₹ <%= o.getTotalAmount() %></td>
            <td><%= o.getOrderDate() %></td>
            <td><%= o.getStatus() %></td>
        </tr>
        <% } %>
    </table>
</div>

<% return; } %>
	

    <h2 style="margin-bottom:20px;">Billing</h2>

    <!-- CUSTOMER INFO -->
    <div class="card">
        <h3>Customer Selected</h3>
        <p><b>Customer ID:</b> <%= customerId %></p>
    </div>

    <!-- ADD PRODUCT -->
    <div class="card">
        <h3>Add Product</h3>

        <form method="post" action="<%=request.getContextPath()%>/BillingServlet">
            <input type="hidden" name="action" value="add">
            <input type="hidden" name="customerId" value="<%=customerId%>">

            <div class="form-group">
                <label>Product</label>
                <select name="productId" required>
                    <option value="">-- Select Product --</option>
                    <% for(Product p : products){ %>
                        <option value="<%=p.getProductId()%>"
   						 	<%= "Not Available".equals(p.getStatus()) ? "disabled" : "" %>>
                            <%=p.getName()%> (₹ <%=p.getPrice()%>) - <%=p.getStatus()%>  
                        </option>
                    <% } %>
                </select>
            </div>

            <div class="form-group">
                <label>Quantity</label>
                <input type="number" name="qty" min="1" required>
            </div>

            <button class="btn">Add to Cart</button>
        </form>
    </div>

<% if (cart != null && !cart.isEmpty()) { %>
<div class="card">
    <h3 style="margin-bottom:15px;">Bill Items</h3>

		<table class="bill-table">
        <tr style="background:#0a1f44; color:#fff;">
            <th style="padding:10px;">Product</th>
            <th>Price</th>
            <th>Qty</th>
            <th>Subtotal</th>
        </tr>

        <% for(CartItem item : cart) {
            double subtotal = item.getProduct().getPrice() * item.getQty();
            grandTotal += subtotal;
        %>
        <tr style="border-bottom:1px solid #ddd;">
            <td><%= item.getProduct().getName() %></td>
            <td>₹ <%= item.getProduct().getPrice() %></td>
            <td><%= item.getQty() %></td>
            <td>₹ <%= subtotal %></td>
        </tr>
        <% } %>
    </table>

    <h3 style="margin-top:15px; text-align:right;">
        Total: ₹ <%= grandTotal %>
    </h3>
</div>
<% } %>


    <!-- GENERATE BILL -->
    <div class="card">
        <h3>Finalize Bill</h3>

        <form method="post" action="<%=request.getContextPath()%>/BillingServlet">
            <input type="hidden" name="action" value="generate">
            <input type="hidden" name="customerId" value="<%=customerId%>">
            <input type="hidden" name="total" value="<%= grandTotal %>">
            

            <button class="btn">Generate Bill</button>
        </form>
    </div>

</div>

</body>
</html>

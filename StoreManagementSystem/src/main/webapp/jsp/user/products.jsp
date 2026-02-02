<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.store.dao.ProductDAO" %>
<%@ page import="com.store.model.Product" %>

<%
    // ===== STAFF SESSION CHECK =====
    if (session == null || session.getAttribute("user") == null) {
        response.sendRedirect(request.getContextPath() + "/jsp/user/login.jsp");
        return;
    }

    ProductDAO dao = new ProductDAO();
    List<Product> products = dao.getAllProducts();
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Products | StoreMS</title>

<!-- Font Awesome -->
<link rel="stylesheet"
      href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

<style>
/* ===== BASE ===== */
body {
    margin: 0;
    background: #f1f5f9;
    font-family: 'Segoe UI', Arial, sans-serif;
}

/* ===== MAIN CONTENT ===== */
.main {
    margin-left: 240px;
    padding: 30px;
}

/* ===== PAGE HEADER ===== */
.page-header {
    margin-bottom: 20px;
}

.page-header h2 {
    color: #0a1f44;
}

/* ===== CARD ===== */
.card {
    background: #ffffff;
    padding: 25px;
    border-radius: 14px;
    box-shadow: 0 10px 25px rgba(0,0,0,0.1);
}

/* ===== TABLE ===== */
table {
    width: 100%;
    border-collapse: collapse;
    margin-top: 15px;
}

th {
    background: #0a1f44;
    color: #fff;
    padding: 12px;
    text-align: center;
}

td {
    padding: 12px;
    border-bottom: 1px solid #ddd;
    text-align: center;
}

.stock-low {
    color: #dc2626;
    font-weight: bold;
}

.stock-ok {
    color: #16a34a;
    font-weight: bold;
}
</style>

</head>
<body>

<!-- ===== STAFF SIDEBAR ===== -->
<jsp:include page="staff-sidebar.jsp" />

<!-- ===== MAIN ===== -->
<div class="main">

    <div class="page-header">
        <h2>Products</h2>
        <p>View available products and stock</p>
    </div>

    <div class="card">

        <table>
            <tr>
                <th>ID</th>
                <th>Product Name</th>
                <th>Price (₹)</th>
                <th>Quantity</th>
                <th>Status</th>
            </tr>

            <%
                for (Product p : products) {
            %>
            <tr>
                <td><%= p.getProductId() %></td>
                <td><%= p.getName() %></td>
                <td><%= p.getPrice() %></td>
                <td><%= p.getQuantity() %></td>
                <td>
                    <% if (p.getQuantity() <= 5) { %>
                        <span class="stock-low">Low Stock</span>
                    <% } else { %>
                        <span class="stock-ok">Available</span>
                    <% } %>
                </td>
            </tr>
            <% } %>
        </table>

    </div>

</div>

</body>
</html>

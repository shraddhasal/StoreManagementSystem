<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="java.util.*"%>
<%@ page import="com.store.dao.ProductDAO"%>
<%@ page import="com.store.model.Product"%>

<%
    if (session == null || !"admin".equals(session.getAttribute("userRole"))) {
        response.sendRedirect(request.getContextPath() + "/jsp/user/login.jsp");
        return;
    }

    ProductDAO dao = new ProductDAO();
    List<Product> products = dao.getStockReport();
%>

<!DOCTYPE html>
<html>
<head>
<title>Stock Report</title>

<style>
.main{
    margin-left:240px;
    padding:30px;
}
.card{
    background:#fff;
    padding:25px;
    border-radius:16px;
    box-shadow:0 10px 25px rgba(0,0,0,.08);
}
.sidebar {
    width: 240px;
    background: #0a1f44;
    color: #fff;
    min-height: 100vh;
    position: fixed;
    left: 0;
    top: 0;
}
table{
    width:100%;
    border-collapse:collapse;
    margin-top:20px;
}
th{
    background:#0a1f44;
    color:#fff;
    padding:12px;
}
td{
    padding:12px;
    border-bottom:1px solid #ddd;
    text-align:center;
}

/* STATUS COLORS */
.in-stock{
    color:#166534;
    font-weight:600;
}
.low-stock{
    color:#92400e;
    font-weight:600;
}
.out-stock{
    color:#991b1b;
    font-weight:600;
}
</style>
</head>

<body>

<jsp:include page="admin-sidebar.jsp"/>

<div class="main">
    <div class="card">
        <h2>📦 Stock Report</h2>
        <p>View current inventory and low stock products</p>

        <table>
            <tr>
                <th>Product</th>
                <th>Quantity</th>
                <th>Status</th>
            </tr>

            <% for(Product p : products){ %>
            <tr>
                <td><%= p.getName() %></td>
                <td><%= p.getQuantity() %></td>
                <td>
                    <% if(p.getQuantity() == 0){ %>
                        <span class="out-stock">Out of Stock</span>
                    <% } else if(p.getQuantity() <= 5){ %>
                        <span class="low-stock">Low Stock</span>
                    <% } else { %>
                        <span class="in-stock">In Stock</span>
                    <% } %>
                </td>
            </tr>
            <% } %>

            <% if(products.isEmpty()){ %>
            <tr>
                <td colspan="3">No products found</td>
            </tr>
            <% } %>

        </table>
    </div>
</div>

</body>
</html>

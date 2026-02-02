<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.store.model.Order" %>

<%@ page import="com.store.dao.OrderDAO" %>

<%
    if (session == null || session.getAttribute("user") == null) {
        response.sendRedirect(request.getContextPath() + "/jsp/user/login.jsp");
        return;
    }

    OrderDAO dao = new OrderDAO();
    List<Order> orders = dao.getAllOrders();

%>

<!DOCTYPE html>
<html>
<head>
<title>Orders | StoreMS</title>

<style>
body{
    margin:0;
    font-family:'Segoe UI',Arial;
    background:#f1f5f9;
    display:flex;
}
.main{
    margin-left:240px;
    padding:30px;
    width:100%;
}
.card{
    background:#fff;
    padding:25px;
    border-radius:14px;
    box-shadow:0 10px 25px rgba(0,0,0,.1);
}
table{
    width:100%;
    border-collapse:collapse;
    margin-top:15px;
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
.status{
    padding:5px 10px;
    border-radius:20px;
    font-size:13px;
}
.Paid{background:#dcfce7;color:#166534;}
.Pending{background:#fef3c7;color:#92400e;}
</style>
</head>

<body>

<!-- STAFF SIDEBAR -->
<jsp:include page="staff-sidebar.jsp" />

<div class="main">
    <h2>Orders</h2>

    <div class="card">
        <table>
            <tr>
                <th>Order ID</th>
                <th>Customer</th>
                <th>Date</th>
                <th>Total</th>
                <th>Status</th>
            </tr>

            <% for(Order o : orders){ %>
<tr>
    <td><%= o.getOrderId() %></td>
    <td><%= o.getCustomerName() %></td>
    <td><%= o.getOrderDate() %></td>
    <td>₹ <%= o.getTotalAmount() %></td>
    <td>
        <span class="status <%= o.getStatus() %>">
            <%= o.getStatus() %>
        </span>
    </td>
</tr>
<% } %>
            

            <% if(orders.isEmpty()){ %>
            <tr>
                <td colspan="5">No orders found</td>
            </tr>
            <% } %>
        </table>
    </div>
</div>

</body>
</html>

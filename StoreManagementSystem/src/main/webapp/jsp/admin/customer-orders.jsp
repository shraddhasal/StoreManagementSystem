<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.store.dao.CustomerDAO" %>
<%@ page import="com.store.dao.OrderDAO" %>
<%@ page import="com.store.model.Customer" %>
<%@ page import="com.store.model.Order" %>

<%
    // ===== ADMIN ONLY ACCESS =====
    if (session == null || session.getAttribute("userRole") == null
            || !"admin".equals(session.getAttribute("userRole"))) {
        response.sendRedirect(request.getContextPath() + "/jsp/user/login.jsp?error=unauthorized");
        return;
    }

String cid = request.getParameter("customerId");

if (cid == null) {
    response.sendRedirect(request.getContextPath() + "/jsp/admin/customers.jsp");
    return;
}

int customerId = Integer.parseInt(cid);


    CustomerDAO customerDAO = new CustomerDAO();
    Customer customer = customerDAO.getCustomerById(customerId);

    OrderDAO orderDAO = new OrderDAO();
    List<Order> orders = orderDAO.getOrdersByCustomerId(customerId);
%>


<!DOCTYPE html>
<html>
<head>
<title>Customer Orders | StoreMS</title>

<style>
/* ===== LAYOUT ===== */
body {
    margin: 0;
    display: flex;
    background: #f1f5f9;
    font-family: 'Segoe UI', Arial, sans-serif;
}

.main {
    padding: 30px;
    width: 100%;
    box-sizing: border-box;
}


.card {
    background: #ffffff;
    padding: 25px;
    border-radius: 14px;
    box-shadow: 0 10px 25px rgba(0,0,0,0.1);
    margin-bottom: 20px;
    width: 100%;
}

table {
    width: 100%;
    border-collapse: collapse;
}

th {
    background: #0a1f44;
    color: #fff;
    padding: 12px;
    text-align: left;
}

td {
    padding: 12px;
    border-bottom: 1px solid #ddd;
    text-align: left;
}



/* ===== BUTTON ===== */
.back-btn {
    display: inline-block;
    margin-bottom: 15px;
    text-decoration: none;
    color: #1e88e5;
    font-weight: 500;
}
</style>
</head>

<body>

<!-- ===== SIDEBAR ===== -->
<jsp:include page="admin-sidebar.jsp" />

<!-- ===== MAIN CONTENT ===== -->
<div class="main">

    <a class="back-btn" href="<%=request.getContextPath()%>/jsp/admin/customers.jsp">
        ← Back to Customers
    </a>

    <h2>Purchase History</h2>
    <div style="height:15px;"></div>
    

    <!-- CUSTOMER INFO -->
    <div class="card">
        <h3>Customer Details</h3>
        <p><b>Name:</b> <%= customer.getName() %></p>
        <p><b>Email:</b> <%= customer.getEmail() %></p>
        <p><b>Phone:</b> <%= customer.getPhone() %></p>
    </div>

    <!-- ORDER LIST -->
    <div class="card">
        <h3>Orders</h3>

        <table>
            <tr>
                <th>Order ID</th>
                <th>Date</th>
                <th>Total Amount</th>
                <th>Status</th>
            </tr>

            <%
                double grandTotal = 0;
                for(Order o : orders){
                    grandTotal += o.getTotalAmount();
            %>
            <tr>
                <td><%= o.getOrderId() %></td>
                <td><%= o.getOrderDate() %></td>
                <td>₹ <%= o.getTotalAmount() %></td>
                <td><%= o.getStatus() %></td>
            </tr>
            <% } %>

            <tr style="background:#0a1f44; color:#fff;">
    <th colspan="3" style="text-align:right;">Total Spent</th>
    <th>₹ <%= grandTotal %></th>
</tr>
            
        </table>
    </div>

</div>

</body>
</html>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.store.dao.CustomerDAO" %>
<%@ page import="com.store.model.Customer" %>

<%
    if (session == null || session.getAttribute("userRole") == null
            || !"admin".equals(session.getAttribute("userRole"))) {
        response.sendRedirect(request.getContextPath() + "/jsp/user/login.jsp?error=unauthorized");
        return;
    }

    CustomerDAO customerDAO = new CustomerDAO();
    List<Customer> customers = customerDAO.getAllCustomers();
%>

<!DOCTYPE html>
<html>
<head>
<title>Customers | StoreMS</title>

<style>
body {
    margin: 0;
    display: flex;
    background: #f1f5f9;
    font-family: 'Segoe UI', Arial, sans-serif;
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

.main {
    margin-left: 240px;
    padding: 30px;
    width: calc(100% - 240px);
}
/* ===== PAGE CONTAINER ===== */
.container {
    width: 100%;
}

/* ===== CARD ===== */
.card {
    background: #ffffff;
    padding: 25px;
    border-radius: 14px;
    box-shadow: 0 10px 25px rgba(0,0,0,0.1);
    width: 100%;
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
}

td {
    padding: 12px;
    border-bottom: 1px solid #ddd;
    text-align: center;
}

.view-btn {
    color: #1e88e5;
    text-decoration: none;
    font-weight: 500;
}

.view-btn:hover {
    text-decoration: underline;
}
</style>
</head>

<body>

<!-- SIDEBAR -->
<jsp:include page="admin-sidebar.jsp" />

<!-- MAIN -->
<div class="main">

    <div class="container">

        <h2 style="margin-bottom:20px;">Customers</h2>

        <div class="card">
            <h3>Customer List</h3>

            <table>
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Email</th>
                    <th>Phone</th>
                    <th>Action</th>
                </tr>

                <%
                    for (Customer c : customers) {
                %>
                <tr>
                    <td><%= c.getCustomerId() %></td>
                    <td><%= c.getName() %></td>
                    <td><%= c.getEmail() %></td>
                    <td><%= c.getPhone() %></td>
                    <td>
                        <a class="view-btn"
                           href="<%=request.getContextPath()%>/jsp/admin/customer-orders.jsp?customerId=<%=c.getCustomerId()%>">
                            View Orders
                        </a>
                    </td>
                </tr>
                <% } %>
            </table>

        </div>

    </div>
</div>

</body>
</html>

<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.store.dao.CustomerDAO" %>
<%@ page import="com.store.model.Customer" %>

<%
    if (session == null || session.getAttribute("user") == null) {
        response.sendRedirect(request.getContextPath() + "/jsp/user/login.jsp");
        return;
    }

    int id = Integer.parseInt(request.getParameter("id"));
    CustomerDAO dao = new CustomerDAO();
    Customer c = dao.getCustomerById(id);
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Customer</title>

<style>
body {
    margin: 0;
    display: flex;
    background: #f1f5f9;
    font-family: 'Segoe UI', Arial, sans-serif;
}

.main {
    margin-left: 240px;
    padding: 30px;
    width: calc(100% - 240px);
}

.card {
    background: #fff;
    max-width: 600px;
    padding: 25px;
    border-radius: 12px;
    box-shadow: 0 10px 25px rgba(0,0,0,0.12);
}

h2 {
    margin-bottom: 20px;
    color: #0a1f44;
}

.form-group {
    margin-bottom: 15px;
}

label {
    display: block;
    margin-bottom: 6px;
    font-weight: 500;
}

input {
    width: 100%;
    padding: 10px;
    border-radius: 6px;
    border: 1px solid #ccc;
}

button {
    background: #0a1f44;
    color: #fff;
    border: none;
    padding: 10px 18px;
    border-radius: 8px;
    cursor: pointer;
    font-size: 14px;
}

button:hover {
    background: #1e88e5;
}


</style>
</head>

<body>

<!-- STAFF SIDEBAR -->
<jsp:include page="staff-sidebar.jsp" />

<!-- MAIN CONTENT -->
<div class="main">

    <div class="card">
        <h2>Edit Customer</h2>

        <form action="<%=request.getContextPath()%>/CustomerServlet" method="post">
            <input type="hidden" name="action" value="update">
            <input type="hidden" name="id" value="<%= c.getCustomerId() %>">

            <div class="form-group">
                <label>Name</label>
                <input type="text" name="name" value="<%= c.getName() %>" required>
            </div>

            <div class="form-group">
                <label>Email</label>
                <input type="email" name="email" value="<%= c.getEmail() %>" required>
            </div>

            <div class="form-group">
                <label>Phone</label>
                <input type="text" name="phone" value="<%= c.getPhone() %>" required>
            </div>

            <button type="submit">Update Customer</button>
        </form>
    </div>

</div>

</body>
</html>

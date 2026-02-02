<%@ page import="java.util.List" %>
<%@ page import="com.store.dao.CustomerDAO" %>
<%@ page import="com.store.model.Customer" %>

<%
    if (session == null || session.getAttribute("user") == null) {
        response.sendRedirect(request.getContextPath()+"/jsp/user/login.jsp");
        return;
    }

    CustomerDAO dao = new CustomerDAO();
    List<Customer> customers = dao.getAllCustomers();
%>

<!DOCTYPE html>
<html>
<head>
<title>Customers | Staff</title>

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
    min-height: 100vh;
    background: #f1f5f9;
}

/* ===== MAIN CONTENT ===== */
.main {
    margin-left: 240px;   /* ✅ THIS IS THE FIX */
    width: calc(100% - 240px);
    padding: 30px;
}


/* ===== PAGE HEADER ===== */
.page-header {
    background: #ffffff;
    padding: 18px 25px;
    border-radius: 12px;
    box-shadow: 0 4px 14px rgba(0,0,0,0.1);
    margin-bottom: 25px;
    display: flex;
    align-items: center;
}

.page-header h2 {
    color: #0a1f44;
    font-size: 22px;
}

/* ===== CARD ===== */
.card {
    background: #ffffff;
    padding: 25px;
    border-radius: 14px;
    box-shadow: 0 10px 25px rgba(0,0,0,0.12);
    margin-bottom: 25px;
}

/* ===== FORM ===== */
.card h3 {
    margin-bottom: 15px;
    color: #0a1f44;
}

input[type=text],
input[type=email] {
    width: 100%;
    padding: 12px;
    margin-bottom: 15px;
    border-radius: 8px;
    border: 1px solid #ccc;
    font-size: 15px;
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
    font-size: 14px;
}

td {
    padding: 12px;
    border-bottom: 1px solid #ddd;
    text-align: center;
    font-size: 14px;
}

a.action {
    color: #1e88e5;
    text-decoration: none;
    font-weight: 500;
}

a.action:hover {
    text-decoration: underline;
}

/* ===== PAGE TITLE SPACING ===== */
.page-title {
    margin-bottom: 25px;   /* space below "Manage Customers" */
}

/* ===== ADD CUSTOMER CARD SPACING ===== */
.add-card {
    margin-bottom: 30px;   /* space between Add Customer & Customer List */
}

</style>



</head>

<body>

<jsp:include page="staff-sidebar.jsp" />

<div class="main">

<h2 class="page-title">Manage Customers</h2>


<div class="card add-card">
    <h3>Add Customer</h3>
    <form action="<%=request.getContextPath()%>/CustomerServlet" method="post">
        <input type="hidden" name="action" value="add">
        <input type="text" name="name" placeholder="Customer Name" required>
        <input type="email" name="email" placeholder="Email" required>
        <input type="text" name="phone" placeholder="Phone" required>
        <button>Add Customer</button>
    </form>
</div>

<div class="card" style="margin-top:20px;">
    <h3>Customer List</h3>
    <table>
        <tr>
            <th>ID</th><th>Name</th><th>Email</th><th>Phone</th><th>Action</th><th>Generated Bill</th>
        </tr>
        <% for(Customer c: customers){ %>
        <tr>
            <td><%=c.getCustomerId()%></td>
            <td><%=c.getName()%></td>
            <td><%=c.getEmail()%></td>
            <td><%=c.getPhone()%></td>
            <td class="action">
                <a href="edit-customer.jsp?id=<%=c.getCustomerId()%>">Edit</a>
                |
                <a href="<%=request.getContextPath()%>/CustomerServlet?action=delete&id=<%=c.getCustomerId()%>"
                   onclick="return confirm('Delete customer?')">Delete</a>
                   
            </td>
            <td>
    <a href="<%=request.getContextPath()%>/jsp/user/billing.jsp?customerId=<%=c.getCustomerId()%>"
       class="btn">
       Create Bill
    </a>
</td>
            
        </tr>
        <% } %>
    </table>
</div>

</div>
</body>
</html>

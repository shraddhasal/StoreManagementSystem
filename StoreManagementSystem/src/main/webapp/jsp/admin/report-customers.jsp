<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="java.util.*"%>
<%@ page import="com.store.dao.CustomerDAO" %>
<%@ page import="com.store.model.Customer" %>

<%
    if (session == null || !"admin".equals(session.getAttribute("userRole"))) {
        response.sendRedirect(request.getContextPath()+"/jsp/user/login.jsp");
        return;
    }

    CustomerDAO dao = new CustomerDAO();
    List<Customer> customers = dao.getCustomerSalesReport();
%>

<!DOCTYPE html>
<html>
<head>
<title>Customer Sales Report</title>

<!-- ✅ Chart.js (ONLY ONCE) -->
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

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
    margin-bottom:30px;
}
.chart-container{
    position: relative;
    height: 260px;   /* 🔑 FIXED HEIGHT (VERY IMPORTANT) */
}
table{
    width:100%;
    border-collapse:collapse;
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
.sidebar {
    width: 240px;
    background: #0a1f44;
    color: #fff;
    min-height: 100vh;
    position: fixed;
    left: 0;
    top: 0;
}
</style>
</head>

<body>

<jsp:include page="admin-sidebar.jsp"/>

<div class="main">

    <!-- ===== CHART CARD ===== -->
    <div class="card">
        <h2>👥 Customer Sales Report</h2>
        <p>Top customers based on total purchase value</p>

        <div class="chart-container">
            <canvas id="customerChart"></canvas>
        </div>
    </div>

    <!-- ===== TABLE ===== -->
    <div class="card">
        <table>
            <tr>
                <th>Customer</th>
                <th>Total Orders</th>
                <th>Total Spent (₹)</th>
            </tr>

            <% for(Customer c : customers){ %>
            <tr>
                <td><%= c.getName() %></td>
                <td><%= c.getTotalOrders() %></td>
                <td>₹ <%= c.getTotalSpent() %></td>
            </tr>
            <% } %>
        </table>
    </div>

</div>

<!-- ===== DATA FROM JSP → JS ===== -->
<script>
const customerNames = [
<%
    for (int i = 0; i < customers.size(); i++) {
%>
    "<%= customers.get(i).getName() %>"<%= (i < customers.size() - 1 ? "," : "") %>
<%
    }
%>
];

const customerTotals = [
<%
    for (int i = 0; i < customers.size(); i++) {
%>
    <%= customers.get(i).getTotalSpent() %><%= (i < customers.size() - 1 ? "," : "") %>
<%
    }
%>
];
</script>

<!-- ===== CHART ===== -->
<script>
const ctx = document.getElementById('customerChart').getContext('2d');

new Chart(ctx, {
    type: 'bar',
    data: {
        labels: customerNames,
        datasets: [{
            data: customerTotals,
            backgroundColor: '#4f8df7',
            borderRadius: 6,
            barThickness: 28,
            maxBarThickness: 32
        }]
    },
    options: {
        responsive: true,
        maintainAspectRatio: false,  // ✅ SAFE now (fixed container)
        animation: {
            duration: 800             // ✅ stops cleanly
        },
        plugins: {
            legend: { display: false },
            tooltip: {
                callbacks: {
                    label: c => '₹ ' + c.raw.toLocaleString()
                }
            }
        },
        scales: {
            x: { grid: { display: false } },
            y: {
                beginAtZero: true,
                ticks: {
                    callback: v => '₹ ' + v.toLocaleString()
                }
            }
        }
    }
});
</script>

</body>
</html>

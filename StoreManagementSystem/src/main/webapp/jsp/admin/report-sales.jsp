<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.*" %>
<%@ page import="com.store.dao.OrderDAO" %>
<%@ page import="com.store.model.Order" %>
<%@ page import="java.util.Map" %>


<%
    // ADMIN AUTH CHECK
    if (session == null || session.getAttribute("userRole") == null
            || !"admin".equals(session.getAttribute("userRole"))) {
        response.sendRedirect(request.getContextPath() + "/jsp/user/login.jsp");
        return;
    }

    String fromDate = request.getParameter("fromDate");
    String toDate = request.getParameter("toDate");

    OrderDAO dao = new OrderDAO();
    List<Order> orders = dao.getSalesReport(fromDate, toDate);

    Map<String, Double> chartData = dao.getDailySales();

    StringBuilder labels = new StringBuilder();
    StringBuilder values = new StringBuilder();

    for (Map.Entry<String, Double> e : chartData.entrySet()) {
        labels.append("'").append(e.getKey()).append("',");
        values.append(e.getValue()).append(",");
    }

    double totalRevenue = 0;
    for (Order o : orders) {
        totalRevenue += o.getTotalAmount();
    }
%>

<!DOCTYPE html>
<html>
<head>
<title>Sales Report | StoreMS</title>

<style>
body{
    margin:0;
    font-family:'Segoe UI', Arial;
    background:#f1f5f9;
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

.main{
    margin-left:240px;
    padding:30px;
    width:calc(100% - 240px);
}

.card{
    background:#fff;
    padding:25px;
    border-radius:14px;
    box-shadow:0 10px 25px rgba(0,0,0,.1);
    margin-bottom:25px;
}

.filter-form{
    display:flex;
    gap:15px;
    align-items:end;
}

.filter-form label{
    font-weight:600;
}

.filter-form input{
    padding:8px;
}

button{
    padding:10px 16px;
    border:none;
    background:#2563eb;
    color:#fff;
    border-radius:6px;
    cursor:pointer;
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
    text-align:left;
}

td{
    padding:12px;
    border-bottom:1px solid #ddd;
}

.total-box{
    text-align:right;
    font-size:18px;
    font-weight:600;
    margin-top:15px;
}
canvas{
    max-width:100%;
}
.card canvas{
    height: 320px !important;
}


</style>
</head>

<body>

<jsp:include page="admin-sidebar.jsp" />

<div class="main">
<div class="card">
    <h3>📊 Sales Overview</h3>
    <canvas id="salesChart" height="120"></canvas>
</div>


    <div class="card">
        <h2>Sales Report</h2>
        <p>View sales by date range</p>

        <form class="filter-form" method="get">
            <div>
                <label>From</label><br>
                <input type="date" name="fromDate" value="<%=fromDate != null ? fromDate : ""%>">
            </div>

            <div>
                <label>To</label><br>
                <input type="date" name="toDate" value="<%=toDate != null ? toDate : ""%>">
            </div>

            <button type="submit">Filter</button>
        </form>
    </div>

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
                <td><%= o.getStatus() %></td>
            </tr>
            <% } %>

            <% if(orders.isEmpty()){ %>
            <tr>
                <td colspan="5">No records found</td>
            </tr>
            <% } %>
        </table>

        <div class="total-box">
            Total Revenue: ₹ <%= totalRevenue %>
        </div>
    </div>

</div>
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

<script>
const ctx = document.getElementById('salesChart').getContext('2d');

/* Gradient */
const gradient = ctx.createLinearGradient(0, 0, 0, 400);
gradient.addColorStop(0, '#3b82f6');   // blue
gradient.addColorStop(1, '#60a5fa');   // light blue

new Chart(ctx, {
    type: 'bar',
    data: {
        labels: [<%= labels.toString() %>],
        datasets: [{
            label: 'Daily Sales (₹)',
            data: [<%= values.toString() %>],
            backgroundColor: gradient,
            borderRadius: 12,
            barThickness: 55,
            hoverBackgroundColor: '#2563eb'
        }]
    },
    options: {
        responsive: true,
        maintainAspectRatio: false,
        plugins: {
            legend: { display: false },
            tooltip: {
                backgroundColor: '#0f172a',
                titleColor: '#fff',
                bodyColor: '#fff',
                padding: 12,
                callbacks: {
                    label: function(ctx) {
                        return ' ₹ ' + ctx.raw.toLocaleString();
                    }
                }
            }
        },
        scales: {
            x: {
                grid: { display: false },
                ticks: {
                    color: '#475569',
                    font: { weight: '600' }
                }
            },
            y: {
                grid: {
                    color: '#e5e7eb',
                    borderDash: [5,5]
                },
                ticks: {
                    callback: function(value) {
                        return '₹ ' + value.toLocaleString();
                    },
                    color: '#475569'
                }
            }
        },
        animation: {
            duration: 1200,
            easing: 'easeOutQuart'
        }
    }
});
</script>

</body>
</html>

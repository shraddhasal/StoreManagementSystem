<%@ page import="java.util.*,com.store.dao.StaffDAO,com.store.model.Staff" %>

<!DOCTYPE html>
<html>
<head>
<title>Manage Staff | StoreMS</title>

<style>
/* ===== DASHBOARD LAYOUT ===== */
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

/* ===== STAFF PAGE ===== */
.staff-container {
    display: flex;
    flex-direction: column;
    gap: 30px;
    max-width: 950px;
}

.staff-form, .staff-table {
    background: #ffffff;
    padding: 20px;
    border-radius: 12px;
    box-shadow: 0 10px 25px rgba(0,0,0,0.1);
}

.staff-form h2, .staff-table h2 {
    margin-bottom: 15px;
}

.staff-form input, .staff-form select, .staff-form button {
    width: 100%;
    padding: 10px;
    margin-bottom: 12px;
}

.staff-form button {
    background: #0a1f44;
    color: #fff;
    border: none;
    border-radius: 8px;
    font-size: 16px;
    cursor: pointer;
}

.staff-form button:hover {
    background: #1e88e5;
}

table {
    width: 100%;
    border-collapse: collapse;
}

th {
    background: #0a1f44;
    color: #fff;
    padding: 12px;
}

td {
    padding: 10px;
    border-bottom: 1px solid #ddd;
    text-align: center;
}
</style>
</head>

<body>

<!-- ===== COMMON SIDEBAR ===== -->
<jsp:include page="admin-sidebar.jsp" />

<!-- ===== MAIN CONTENT ===== -->
<div class="main">

    <h2 style="margin-bottom:20px;">Manage Staff</h2>

    <!-- SUCCESS / INFO MESSAGE -->
    <%
        String msg = request.getParameter("msg");
        if ("added".equals(msg)) {
    %>
        <p id="successMsg" style="color:green; margin-bottom:15px;">
     Staff added successfully
</p>

    <%
        } else if ("updated".equals(msg)) {
    %>
        <p id="successMsg" style="color:green; margin-bottom:15px;">
     Staff updated successfully
</p>
    <%
        } else if ("deleted".equals(msg)) {
    %>
        <p id="successMsg" style="color:green; margin-bottom:15px;">
     Staff deleted successfully
</p>
    <%
        }
    %>

    <div class="staff-container">

        <!-- ===== ADD STAFF ===== -->
        <div class="staff-form">
            <h2>Add Staff</h2>

            <form action="<%=request.getContextPath()%>/StaffServlet" method="post">
                <input type="text" name="name" placeholder="Staff Name" required>
                <input type="email" name="email" placeholder="Email" required>
                <input type="password" name="password" placeholder="Password" required>
                <input type="text" name="phone" placeholder="Phone" required>

                <select name="role">
                    <option value="staff">Staff</option>
                    <option value="admin">Admin</option>
                </select>

                <select name="status">
                    <option value="active">Active</option>
                    <option value="inactive">Inactive</option>
                </select>

                <button>Add Staff</button>
            </form>
        </div>

        <!-- ===== STAFF LIST ===== -->
        <div class="staff-table">
            <h2>Staff List</h2>

            <table>
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Email</th>
                    <th>Phone</th>
                    <th>Role</th>
                    <th>Status</th>
                    <th>Action</th>
                </tr>

                <%
                    StaffDAO dao = new StaffDAO();
                    List<Staff> list = dao.getAllStaff();
                    for (Staff s : list) {
                %>
                <tr>
                    <td><%=s.getStaffId()%></td>
                    <td><%=s.getName()%></td>
                    <td><%=s.getEmail()%></td>
                    <td><%=s.getPhone()%></td>
                    <td><%=s.getRole()%></td>
                    <td><%=s.getStatus()%></td>
                    <td>
                        <a href="<%=request.getContextPath()%>/jsp/admin/edit-staff.jsp?id=<%=s.getStaffId()%>">
                            Edit
                        </a>
                        |
                        <a href="<%=request.getContextPath()%>/StaffServlet?id=<%=s.getStaffId()%>"
                           style="color:red;"
                           onclick="return confirm('Are you sure you want to delete this staff?');">
                            Delete
                        </a>
                    </td>
                </tr>
                <% } %>
            </table>
        </div>

    </div>
</div>
<script>
    setTimeout(function () {
        const msg = document.getElementById("successMsg");
        if (msg) {
            msg.style.display = "none";

            // remove msg from URL
            const url = new URL(window.location);
            url.searchParams.delete("msg");
            window.history.replaceState({}, document.title, url);
        }
    }, 3000); // 3 seconds
</script>

</body>
</html>

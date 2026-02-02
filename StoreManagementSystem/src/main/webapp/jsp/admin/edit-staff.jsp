<%@ page import="com.store.dao.StaffDAO,com.store.model.Staff" %>

<!DOCTYPE html>
<html>
<head>
<title>Edit Staff | StoreMS</title>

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

/* ===== EDIT STAFF CARD ===== */
.edit-container {
    max-width: 500px;
    background: #ffffff;
    padding: 25px;
    border-radius: 12px;
    box-shadow: 0 10px 25px rgba(0,0,0,0.1);
}

.edit-container h2 {
    margin-bottom: 20px;
}

.edit-container input,
.edit-container select,
.edit-container button {
    width: 100%;
    padding: 10px;
    margin-bottom: 12px;
}

.edit-container button {
    background: #0a1f44;
    color: #fff;
    border: none;
    border-radius: 8px;
    font-size: 16px;
    cursor: pointer;
}

.edit-container button:hover {
    background: #1e88e5;
}
</style>
</head>

<body>

<!-- ===== COMMON SIDEBAR ===== -->
<jsp:include page="admin-sidebar.jsp" />

<%
    int id = Integer.parseInt(request.getParameter("id"));
    StaffDAO dao = new StaffDAO();
    Staff s = dao.getStaffById(id);
%>

<!-- ===== MAIN CONTENT ===== -->
<div class="main">

    <h2 style="margin-bottom:20px;">Edit Staff</h2>

    <div class="edit-container">

        <form action="<%=request.getContextPath()%>/StaffServlet" method="post">

            <input type="hidden" name="staffId" value="<%=s.getStaffId()%>">

            <input type="text" name="name"
                   value="<%=s.getName()%>"
                   placeholder="Staff Name" required>

            <input type="email" name="email"
                   value="<%=s.getEmail()%>"
                   placeholder="Email" required>

            <input type="password" name="password"
                   value="<%=s.getPassword()%>"
                   placeholder="Password" required>

            <input type="text" name="phone"
                   value="<%=s.getPhone()%>"
                   placeholder="Phone" required>

            <select name="role">
                <option value="staff" <%= "staff".equals(s.getRole()) ? "selected" : "" %>>
                    Staff
                </option>
                <option value="admin" <%= "admin".equals(s.getRole()) ? "selected" : "" %>>
                    Admin
                </option>
            </select>

            <select name="status">
                <option value="active" <%= "active".equals(s.getStatus()) ? "selected" : "" %>>
                    Active
                </option>
                <option value="inactive" <%= "inactive".equals(s.getStatus()) ? "selected" : "" %>>
                    Inactive
                </option>
            </select>

            <button>Update Staff</button>

        </form>

    </div>

</div>

</body>
</html>

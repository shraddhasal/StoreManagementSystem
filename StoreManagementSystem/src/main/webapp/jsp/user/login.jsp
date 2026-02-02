<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
    
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login | StoreMS</title>

<!-- Font Awesome Icons -->
<link rel="stylesheet"
      href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

<style>
/* ===== RESET ===== */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Segoe UI', Arial, sans-serif;
}

/* ===== BODY ===== */
body {
    height: 100vh;
    background: linear-gradient(to right, #0b2c6f, #1ea7ff);
    display: flex;
    align-items: center;
    justify-content: center;
}

/* ===== LOGIN CARD ===== */
.login-card {
    background: #ffffff;
    width: 380px;
    padding: 35px;
    border-radius: 14px;
    box-shadow: 0 20px 40px rgba(0,0,0,0.25);
    text-align: center;
}

/* ===== TITLE ===== */
.login-card h2 {
    margin-bottom: 5px;
    color: #0b2c6f;
}

.login-card p {
    color: #555;
    margin-bottom: 25px;
    font-size: 14px;
}

/* ===== INPUT GROUP ===== */
.input-group {
    position: relative;
    margin-bottom: 18px;
}

.input-group i {
    position: absolute;
    top: 50%;
    left: 12px;
    transform: translateY(-50%);
    color: #1e88e5;
    font-size: 16px;
}

.input-group input,
.input-group select {
    width: 100%;
    padding: 12px 12px 12px 40px;
    border-radius: 8px;
    border: 1px solid #ccc;
    font-size: 14px;
}

/* ===== BUTTON ===== */
.login-btn {
    width: 100%;
    background: #22c55e;
    color: #fff;
    border: none;
    padding: 12px;
    border-radius: 8px;
    font-size: 16px;
    cursor: pointer;
    margin-top: 10px;
}

.login-btn:hover {
    background: #16a34a;
}

/* ===== EXTRA ===== */
.back-home {
    margin-top: 15px;
    font-size: 14px;
}

.back-home a {
    color: #1e88e5;
    text-decoration: none;
}
</style>

</head>
<body>

<!-- ===== LOGIN CARD ===== -->
<div class="login-card">

    <h2>
        <i class="fa-solid fa-store"></i> StoreMS
    </h2>
    <p>Login to your account</p>
    
    <%-- ERROR MESSAGE --%>
    <%
        if ("unauthorized".equals(request.getParameter("error"))) {
    %>
        <p style="color:red; margin-bottom:15px;">
            Access denied. Only Admin and Staff are allowed.
        </p>
    <%
        }
    %>

    <!-- CONNECT TO SERVLET LATER -->
    <form action="<%= request.getContextPath() %>/LoginServlet" method="post">
    

        <div class="input-group">
            <i class="fa-solid fa-user"></i>
            <input type="text" name="username" placeholder="Username" required>
        </div>

        <div class="input-group">
            <i class="fa-solid fa-lock"></i>
            <input type="password" name="password" placeholder="Password" required>
        </div>

        <div class="input-group">
            <i class="fa-solid fa-user-shield"></i>
            <select name="role" required>
                <option value="">Select Role</option>
                <option value="admin">Admin</option>
                <option value="staff">Staff</option>
            </select>
        </div>

        <button class="login-btn" type="submit">
            <i class="fa-solid fa-right-to-bracket"></i> Login
        </button>

    </form>

    <div class="back-home">
<a href="<%= request.getContextPath() %>/index.jsp">
    <i class="fa-solid fa-arrow-left"></i> Back to Home
</a>

    </div>

</div>

</body>
</html>

<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Store Management System</title>

<!-- Font Awesome Icons (CDN) -->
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
    background: #0b2c6f;
}

/* ===== NAVBAR ===== */
.navbar {
    background: #0a1f44;   /* solid dark blue */
    padding: 15px 40px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    color: #fff;
    box-shadow: 0 4px 12px rgba(0,0,0,0.35);
    position: sticky;
    top: 0;
    z-index: 1000;
}

.logo {
    font-size: 22px;
    font-weight: bold;
    display: flex;
    align-items: center;
    gap: 8px;
}

.navbar nav a {
    color: #ffffff;
    text-decoration: none;
    margin-left: 22px;
    font-size: 14px;
    opacity: 0.9;
}

.navbar nav a:hover {
    opacity: 1;
}

.login-btn {
    background: #1ea7ff;
    padding: 7px 18px;
    border-radius: 6px;
    font-weight: 500;
}


/* ===== HERO SECTION ===== */
.hero {
    background: linear-gradient(to right, #0b2c6f, #1ea7ff);
    color: #fff;
    text-align: center;
    padding: 90px 20px;
}


.hero h1 {
    font-size: 42px;
    margin-bottom: 10px;
}

.hero p {
    font-size: 18px;
    margin-bottom: 25px;
}

.hero .btn {
    background: #22c55e;
    color: #fff;
    padding: 14px 32px;
    text-decoration: none;
    border-radius: 8px;
    font-size: 16px;
}

/* ===== FEATURES ===== */
.features {
    background: #ffffff;
    padding: 60px 40px;
    text-align: center;
}

.features h2 {
    margin-bottom: 40px;
    font-size: 28px;
}

.feature-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
    gap: 25px;
}

.feature-card {
    background: #fff;
    padding: 25px;
    border-radius: 12px;
    box-shadow: 0 10px 25px rgba(0,0,0,0.1);
}

.feature-icon {
    font-size: 40px;
    color: #1e88e5;
    margin-bottom: 15px;
}

.feature-card h3 {
    margin-bottom: 10px;
}

/* ===== WHY SECTION ===== */
.why {
    background: #eaf4ff;
    padding: 50px 40px;
    text-align: center;
}

.why h2 {
    margin-bottom: 20px;
}

.why p {
    font-size: 17px;
    margin: 8px 0;
    color: #333;
}

/* ===== FOOTER ===== */
footer {
    background: #0f172a;
    color: #fff;
    text-align: center;
    padding: 15px;
    font-size: 14px;
}
</style>

</head>
<body>

<!-- ===== NAVBAR ===== -->
<header class="navbar">
    <div class="logo">
        <i class="fa-solid fa-store"></i> StoreMS
    </div>
    <nav>
        <a href="#">Home</a>
        <a href="#">Features</a>
        <a href="<%= request.getContextPath() %>/jsp/user/contact.jsp">Contact Us</a>
        <a href="<%= request.getContextPath() %>/jsp/user/login.jsp" class="login-btn">
    Login
</a>
        
    </nav>
</header>

<!-- ===== HERO ===== -->
<section class="hero">
    <h1>Store Management System</h1>
    <p>Manage inventory, sales, purchases, and customers efficiently.</p>
    <a href="<%= request.getContextPath() %>/jsp/user/login.jsp" class="btn">
    Get Started
</a>
    
</section>

<!-- ===== FEATURES ===== -->
<section class="features">
    <h2>Key Features</h2>

    <div class="feature-grid">

        <div class="feature-card">
            <i class="fa-solid fa-box feature-icon"></i>
            <h3>Inventory</h3>
            <p>Track products and stock levels in real time.</p>
        </div>

        <div class="feature-card">
            <i class="fa-solid fa-file-invoice-dollar feature-icon"></i>
            <h3>Sales</h3>
            <p>Generate bills and manage daily sales easily.</p>
        </div>

        <div class="feature-card">
            <i class="fa-solid fa-users feature-icon"></i>
            <h3>Customers</h3>
            <p>Store customer details and purchase history.</p>
        </div>

        <div class="feature-card">
            <i class="fa-solid fa-chart-line feature-icon"></i>
            <h3>Reports</h3>
            <p>View sales and stock reports instantly.</p>
        </div>

    </div>
</section>

<!-- ===== WHY ===== -->
<section class="why">
    <h2>Why Choose StoreMS?</h2>
    <p>✔ Easy to use interface</p>
    <p>✔ Secure login system</p>
    <p>✔ Saves time and effort</p>
    <p>✔ Fast & reliable</p>
</section>

<!-- ===== FOOTER ===== -->
<footer>
    © 2026 Store Management System | Developed by Shraddha
</footer>

</body>
</html>

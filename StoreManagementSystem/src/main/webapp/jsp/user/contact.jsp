<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Contact Us | StoreMS</title>

<!-- Font Awesome -->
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
/* ===== HERO ===== */
.hero {
    background: linear-gradient(to right, #0b2c6f, #1e88e5);
    color: #fff;
    text-align: center;
    padding: 60px 20px;
}

.hero h1 {
    font-size: 36px;
    margin-bottom: 10px;
}

.hero p {
    font-size: 16px;
    opacity: 0.9;
}

/* ===== CONTACT SECTION ===== */
.contact-container {
    max-width: 1100px;
    margin: 60px auto;
    padding: 0 20px;
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 40px;
}

/* ===== LEFT INFO ===== */
.contact-info {
    background: #ffffff;
    padding: 30px;
    border-radius: 14px;
    box-shadow: 0 10px 25px rgba(0,0,0,0.1);
}

.contact-info h2 {
    color: #0a1f44;
    margin-bottom: 20px;
}

.info-item {
    display: flex;
    align-items: center;
    margin-bottom: 18px;
    color: #333;
}

.info-item i {
    font-size: 20px;
    color: #1e88e5;
    margin-right: 15px;
}

.contact-image {
    margin-top: 20px;
    text-align: center;
}

.contact-image img {
    width: 100%;
    max-width: 320px;
}

/* ===== FORM ===== */
.contact-form {
    background: #ffffff;
    padding: 30px;
    border-radius: 14px;
    box-shadow: 0 10px 25px rgba(0,0,0,0.1);
}

.contact-form h2 {
    color: #0a1f44;
    margin-bottom: 20px;
}

.contact-form input,
.contact-form textarea {
    width: 100%;
    padding: 12px;
    margin-bottom: 15px;
    border-radius: 8px;
    border: 1px solid #ccc;
    font-size: 14px;
}

.contact-form button {
    background: #22c55e;
    color: #fff;
    border: none;
    padding: 12px;
    width: 100%;
    border-radius: 8px;
    font-size: 16px;
    cursor: pointer;
}

.contact-form button:hover {
    background: #16a34a;
}

/* ===== FOOTER ===== */
footer {
    background: #0a1f44;
    color: #fff;
    text-align: center;
    padding: 15px;
    margin-top: 40px;
    font-size: 14px;
}

/* ===== RESPONSIVE ===== */
@media(max-width: 900px) {
    .contact-container {
        grid-template-columns: 1fr;
    }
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
        <a href="<%= request.getContextPath() %>/index.jsp">Home</a>
        <a href="#">Features</a>
        <a href="<%= request.getContextPath() %>/jsp/user/contact.jsp">Contact Us</a>
        <a href="<%= request.getContextPath() %>/jsp/user/login.jsp" class="login-btn">Login</a>
    </nav>
</header>

<!-- ===== HERO ===== -->
<section class="hero">
    <h1>Contact StoreMS</h1>
    <p>We’re here to help you manage your store better</p>
</section>

<!-- ===== CONTACT ===== -->
<section class="contact-container">

    <!-- LEFT INFO -->
    <div class="contact-info">
        <h2>Get in Touch</h2>

        <div class="info-item">
            <i class="fa-solid fa-location-dot"></i>
            <span>Pune, Maharashtra, India</span>
        </div>

        <div class="info-item">
            <i class="fa-solid fa-envelope"></i>
            <span>support@storems.com</span>
        </div>

        <div class="info-item">
            <i class="fa-solid fa-phone"></i>
            <span>+91 98765 43210</span>
        </div>

        <div class="contact-image">
            <img src="https://cdn-icons-png.flaticon.com/512/5974/5974636.png"
                 alt="Contact Illustration">
        </div>
    </div>

    <!-- RIGHT FORM -->
    <div class="contact-form">
        <h2>Send Message</h2>

        <form>
            <input type="text" placeholder="Your Name" required>
            <input type="email" placeholder="Your Email" required>
            <textarea rows="5" placeholder="Your Message" required></textarea>
            <button type="submit">
                <i class="fa-solid fa-paper-plane"></i> Send Message
            </button>
        </form>
    </div>

</section>

<!-- ===== FOOTER ===== -->
<footer>
    © 2026 Store Management System | Contact Support
</footer>

</body>
</html>

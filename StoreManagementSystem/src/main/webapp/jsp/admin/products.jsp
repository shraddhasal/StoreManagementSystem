<%@ page import="java.util.*,com.store.dao.ProductDAO,com.store.model.Product" %>

<!DOCTYPE html>
<html>
<head>
<title>Manage Products | StoreMS</title>

<style>

/* ===== DASHBOARD LAYOUT (REQUIRED FOR SIDEBAR) ===== */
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
    margin-left: 240px;   /* 👈 THIS IS THE KEY */
    padding: 30px;
    width: calc(100% - 240px);
}

/* ===== PRODUCT PAGE ONLY ===== */
.product-container {
    display: flex;
    flex-direction: column;   /* 👈 vertical */
    gap: 30px;
    max-width: 900px;
}


.product-form {
    background: #ffffff;
    padding: 20px;
    border-radius: 12px;
    box-shadow: 0 10px 25px rgba(0,0,0,0.1);
}

.product-form h2 {
    margin-bottom: 15px;
}

.product-form input,
.product-form button {
    width: 100%;
    padding: 10px;
    margin-bottom: 12px;
}

.product-table {
    background: #ffffff;
    padding: 20px;
    border-radius: 12px;
    box-shadow: 0 10px 25px rgba(0,0,0,0.1);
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

button:hover {
    background: #1e88e5;
}

</style>
</head>

<body>

<!-- ===== COMMON SIDEBAR ===== -->
<jsp:include page="admin-sidebar.jsp" />

<!-- ===== MAIN CONTENT ===== -->
<div class="main">

    <h2 style="margin-bottom: 20px;">Manage Products</h2>
    
	<%
    if ("updated".equals(request.getParameter("msg"))) {
%>
    <div id="successMsg" style="
        background:#dcfce7;
        color:#166534;
        padding:10px 15px;
        border-radius:6px;
        margin-bottom:20px;
        width:fit-content;
    ">
        Product updated successfully
    </div>
<%
    }
%>
	
	
    <div class="product-container">
   
    

        <!-- ADD PRODUCT -->
        <div class="product-form">
            <h2>Add Product</h2>
            
            

            <form action="<%=request.getContextPath()%>/ProductServlet" method="post">
                <input type="text" name="name" placeholder="Product Name" required>
                <input type="number" step="0.01" name="price" placeholder="Price" required>
                <input type="number" name="quantity" placeholder="Quantity" required>
                <button style="
    background:#0a1f44;
    color:#fff;
    border:none;
    padding:12px;
    width:100%;
    border-radius:8px;
    font-size:16px;
    cursor:pointer;
">
    Add Product
</button>
                
            </form>
        </div>

        <!-- PRODUCT LIST -->
        <div class="product-table">
            <h2>Product List</h2>

            <table>
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Price</th>
                    <th>Qty</th>
                    <th>Action</th>
                </tr>

                <%
                    ProductDAO dao = new ProductDAO();
                    List<Product> list = dao.getAllProducts();
                    for(Product p : list){
                %>
                <tr>
                    <td><%=p.getProductId()%></td>
                    <td><%=p.getName()%></td>
                    <td><%=p.getPrice()%></td>
                    <td><%=p.getQuantity()%></td>
                    <td>
                        
   						 <a href="<%=request.getContextPath()%>/jsp/admin/edit-product.jsp?id=<%=p.getProductId()%>">Edit</a>
    |
    					 <a href="<%=request.getContextPath()%>/ProductServlet?id=<%=p.getProductId()%>"style="color:red;">Delete</a>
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

            const url = new URL(window.location);
            url.searchParams.delete("msg");
            window.history.replaceState({}, document.title, url);
        }
    }, 3000);
</script>


</body>
</html>

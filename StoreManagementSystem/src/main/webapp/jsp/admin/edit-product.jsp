<%@ page import="com.store.dao.ProductDAO,com.store.model.Product" %>

<jsp:include page="admin-sidebar.jsp" />

<%
    int id = Integer.parseInt(request.getParameter("id"));
    ProductDAO dao = new ProductDAO();
    Product p = dao.getProductById(id);
%>

<!DOCTYPE html>
<html>
<head>
<title>Edit Product | StoreMS</title>

<style>
/* ===== MATCH ADD PRODUCT UI ===== */
.edit-container {
    max-width: 900px;
    background: #ffffff;
    padding: 25px;
    border-radius: 14px;
    box-shadow: 0 10px 25px rgba(0,0,0,0.1);
}

.edit-container h2 {
    margin-bottom: 20px;
}

.edit-container input {
    width: 100%;
    padding: 12px;
    margin-bottom: 15px;
    border-radius: 8px;
    border: 1px solid #ccc;
    font-size: 14px;
}

button:hover {
    background: #1e88e5;
}



</style>
</head>

<body>

<div class="main">

    <h2>Edit Product</h2>

    <div class="edit-container">

        <form action="<%=request.getContextPath()%>/ProductServlet" method="post">

            <input type="hidden" name="productId" value="<%=p.getProductId()%>">

            <input type="text" name="name"
                   value="<%=p.getName()%>"
                   placeholder="Product Name" required>

            <input type="number" step="0.01" name="price"
                   value="<%=p.getPrice()%>"
                   placeholder="Price" required>

            <input type="number" name="quantity"
                   value="<%=p.getQuantity()%>"
                   placeholder="Quantity" required>

            <button style="
    background:#0a1f44;
    color:#fff;
    border:none;
    padding:12px;
    width:100%;
    border-radius:8px;
    font-size:16px;
    font-size:16px;
    cursor:pointer;
">
    Update Product
</button>
            

        </form>

    </div>

</div>

</body>
</html>

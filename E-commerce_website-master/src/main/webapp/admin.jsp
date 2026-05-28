<%@page import="java.util.Map"%>
<%@page import="com.learn.mycart.helper.Helper"%>
<%@page import="java.util.List"%>
<%@page import="com.learn.mycart.helper.FactoryProvider"%>
<%@page import="com.learn.mycart.dao.*"%>
<%@page import="com.learn.mycart.entities.*"%>

<%
User currentUser = (User) session.getAttribute("current-user");

if (currentUser == null) {
    session.setAttribute("message", "You are not logged in !! Login first");
    response.sendRedirect("login.jsp");
    return;
} else {
    if (currentUser.getUserType().equals("normal")) {
        session.setAttribute("message", "You are not Admin !! Do not access this page");
        response.sendRedirect("login.jsp");
        return;
    }
}
%>

<%
CategoryDao cdao = new CategoryDao(FactoryProvider.getFactory());
List<Category> list = cdao.getCategories();

ProductDao pdao = new ProductDao(FactoryProvider.getFactory());
List<Product> plist = pdao.getAllProducts();

Map<String, Long> m = Helper.getCounts(FactoryProvider.getFactory());
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Panel</title>

<%@include file="components/common_css_js.jsp"%>

</head>
<body>

<%@include file="components/navbar.jsp"%>

<div class="container admin mt-3">

    <%@include file="components/message.jsp"%>

    <!-- COUNTS -->
    <div class="row mt-3">

        <div class="col-md-4">
            <div class="card text-center">
                <div class="card-body">
                    <img style="max-width:125px;" src="img/user.png">
                    <h1><%=m.get("userCount")%></h1>
                    <h3>Users</h3>
                </div>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card text-center">
                <div class="card-body">
                    <img style="max-width:125px;" src="img/category.png">
                    <h1><%=list.size()%></h1>
                    <h3>Categories</h3>
                </div>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card text-center">
                <div class="card-body">
                    <img style="max-width:125px;" src="img/product.png">
                    <h1><%=m.get("productCount")%></h1>
                    <h3>Products</h3>
                </div>
            </div>
        </div>

    </div>

    <!-- ADD SECTION -->
    <div class="row mt-3">

        <!-- ADD CATEGORY -->
        <div class="col-md-6">
            <div class="card" data-toggle="modal" data-target="#add-category-modal">
                <div class="card-body text-center">
                    <img style="max-width:125px;" src="img/keys.png">
                    <p>Click here to add new category</p>
                    <h2>Add Categories</h2>
                </div>
            </div>
        </div>

        <!-- ADD PRODUCT -->
        <div class="col-md-6">
            <div class="card" data-toggle="modal" data-target="#add-product-modal">
                <div class="card-body text-center">
                    <img style="max-width:125px;" src="img/add.png">
                    <p>Click here to add new product</p>
                    <h2>Add Products</h2>
                </div>
            </div>
        </div>

    </div>

    <!-- PRODUCTS -->
    <div class="container mt-5">
        <h3 class="text-center">All Products</h3>

        <div class="row">

            <% if(plist != null){ for(Product p : plist){ %>

            <div class="col-md-3">
                <div class="card mt-3">

                    <div class="card-body text-center">
                        <img src="img/products/<%=p.getpPhoto()%>" style="max-height:150px;">
                        <h5><%=p.getpName()%></h5>
                        <p>₹ <%=p.getPriceAfterApplyDiscount()%></p>
                    </div>

                    <div class="card-footer text-center">
                        <a href="DeleteServlet?type=product&id=<%=p.getPid()%>"
                           class="btn btn-danger btn-sm"
                           onclick="return confirm('Delete this product?')">
                           Delete
                        </a>
                    </div>

                </div>
            </div>

            <% }} %>

        </div>
    </div>

    <!-- CATEGORIES -->
    <div class="container mt-5">
        <h3 class="text-center">All Categories</h3>

        <div class="row">

            <% if(list != null){ for(Category c : list){ %>

            <div class="col-md-4">
                <div class="card mt-3">

                    <div class="card-body text-center">
                        <h5><%=c.getCategoryTitle()%></h5>
                        <p>Category</p>
                    </div>

                    <div class="card-footer text-center">
                        <a href="DeleteServlet?type=category&id=<%=c.getCategoryId()%>"
                           class="btn btn-danger btn-sm"
                           onclick="return confirm('Delete this category?')">
                           Delete
                        </a>
                    </div>

                </div>
            </div>

            <% }} %>

        </div>
    </div>

</div>

<%@include file="components/common_modals.jsp"%>

</body>
</html>
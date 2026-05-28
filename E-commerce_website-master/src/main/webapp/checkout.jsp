<%
User user = (User) session.getAttribute("current-user");
if (user == null) {
    session.setAttribute("message", "You are not logged in !! Login first to access checkout page");
    response.sendRedirect("login.jsp");
    return;
}
%>

<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Mycart : Checkout</title>
<%@include file="components/common_css_js.jsp"%>
</head>
<body>

<%@include file="components/navbar.jsp"%>

<div class="container">
    <div class="row mt-5">

        <div class="col-md-6">
            <div class="card">
                <div class="card-body">
                    <h3 class="text-center mb-5">Your selected items</h3>
                    <div class="cart-body"></div>
                </div>
            </div>
        </div>

        <div class="col-md-6">
            <div class="card">
                <div class="card-body">
                    <h3 class="text-center mb-5">Your details for order</h3>

                    <!-- ✅ FIXED FORM -->
                    <form action="OrderServlet" method="post">

                        <div class="form-group">
                            <label>Email address</label>
                            <input value="<%=user.getUserEmail()%>" type="email" class="form-control">
                        </div>

                        <div class="form-group">
                            <label>Your name</label>
                            <input value="<%=user.getUserName()%>" type="text" class="form-control">
                        </div>

                        <div class="form-group">
                            <label>Your shipping address</label>
                            <textarea class="form-control" rows="3"><%=user.getUserAddress()%></textarea>
                        </div>

                        <div class="form-group">
                            <label>Your Contact Number</label>
                            <input value="<%=user.getUserPhone()%>" type="text" class="form-control">
                        </div>

                        <!-- ✅ FIXED BUTTONS -->
                        <div class="container text-center mt-3">
                            <button type="submit" class="btn btn-outline-success">Order now</button>
                            <a href="index.jsp" class="btn btn-outline-primary">Continue shopping</a>
                        </div>

                    </form>
                    <!-- ✅ FORM CLOSED PROPERLY -->

                </div>
            </div>
        </div>

    </div>
</div>

<%@include file="components/common_modals.jsp"%>

</body>
</html>
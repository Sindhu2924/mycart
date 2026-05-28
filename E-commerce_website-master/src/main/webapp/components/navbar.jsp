<%@page import="java.util.List"%>
<%@page import="com.learn.mycart.dao.CategoryDao"%>
<%@page import="com.learn.mycart.entities.Category"%>
<%@page import="com.learn.mycart.helper.FactoryProvider"%>
<%@page import="com.learn.mycart.entities.User"%>

<%
User user_nav = (User) session.getAttribute("current-user");

CategoryDao cdao_nav = new CategoryDao(FactoryProvider.getFactory());
List<Category> clist_nav = cdao_nav.getCategories();
%>

<nav class="navbar navbar-expand-lg navbar-dark custom-bg">
  <div class="container-fluid">

    <!-- Logo -->
    <a class="navbar-brand" href="index.jsp">Mycart</a>

    <!-- Toggle -->
    <button class="navbar-toggler" type="button" data-toggle="collapse"
      data-target="#navbarSupportedContent">
      <span class="navbar-toggler-icon"></span>
    </button>

    <!-- Navbar content -->
    <div class="collapse navbar-collapse" id="navbarSupportedContent">

      <!-- LEFT SIDE -->
      <ul class="navbar-nav mr-auto">

        <!-- Home -->
        <li class="nav-item">
          <a class="nav-link active" href="index.jsp">Home</a>
        </li>

        <!-- Categories -->
        <li class="nav-item dropdown">
          <a class="nav-link dropdown-toggle" href="#" data-toggle="dropdown">
            Categories
          </a>

          <div class="dropdown-menu">
            <a class="dropdown-item" href="index.jsp?category=all">All</a>

            <% for(Category c : clist_nav){ %>
              <a class="dropdown-item"
                 href="index.jsp?category=<%=c.getCategoryId()%>">
                 <%=c.getCategoryTitle()%>
              </a>
            <% } %>
          </div>
        </li>

      </ul>

      <!-- RIGHT SIDE -->
      <ul class="navbar-nav ml-auto">
      
    
    
    <!-- CART -->
<li class="nav-item">

    <a href="#"
       class="nav-link text-white"
       data-toggle="modal"
       data-target="#cart"
       style="background:none; border:none; box-shadow:none;">

        &#128722; <span class="cart-items">( 0 )</span>

    </a>

</li>



        <% if(user_nav == null){ %>

            <!-- NOT LOGGED IN -->
            <li class="nav-item">
                <a class="nav-link" href="login.jsp">Login</a>
            </li>

            <li class="nav-item">
                <a class="nav-link" href="register.jsp">Register</a>
            </li>

        <% } else { %>

            <!-- LOGGED IN -->
            <li class="nav-item">
                <a class="nav-link" href="#">
                    <%= user_nav.getUserName() %>
                </a>
            </li>

            <li class="nav-item">
                <a class="nav-link" href="LogoutServlet">Logout</a>
            </li>

        <% } %>

      </ul>

    </div>
  </div>
</nav>
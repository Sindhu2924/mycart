<!-- CATEGORY MODAL -->
<div class="modal fade" id="add-category-modal" tabindex="-1">
  <div class="modal-dialog">
    <div class="modal-content">

      <div class="modal-header">
        <h5 class="modal-title">Fill Category Details</h5>
        <button type="button" class="close" data-dismiss="modal">&times;</button>
      </div>

      <div class="modal-body">

        <form action="ProductOperationServlet" method="post">
          <input type="hidden" name="operation" value="addcategory">

          <div class="form-group">
            <input type="text"
                   class="form-control"
                   name="catTitle"
                   placeholder="Enter category title"
                   required>
          </div>

          <div class="form-group">
            <textarea class="form-control"
                      name="catDescription"
                      placeholder="Enter category description"
                      required></textarea>
          </div>

          <div class="container text-center">
            <button class="btn btn-outline-success">
              Add Category
            </button>
          </div>

        </form>

      </div>

    </div>
  </div>
</div>



<!-- PRODUCT MODAL -->
<div class="modal fade" id="add-product-modal" tabindex="-1">
  <div class="modal-dialog">
    <div class="modal-content">

      <div class="modal-header">
        <h5 class="modal-title">Fill Product Details</h5>
        <button type="button" class="close" data-dismiss="modal">&times;</button>
      </div>

      <div class="modal-body">

        <form action="ProductOperationServlet"
              method="post"
              enctype="multipart/form-data">

          <input type="hidden" name="operation" value="addproduct">

          <div class="form-group">
            <input type="text"
                   class="form-control"
                   name="pName"
                   placeholder="Enter product name"
                   required>
          </div>

          <div class="form-group">
            <textarea class="form-control"
                      name="pDesc"
                      placeholder="Enter product description"
                      required></textarea>
          </div>

          <div class="form-group">
            <input type="number"
                   class="form-control"
                   name="pPrice"
                   placeholder="Enter product price"
                   required>
          </div>

          <div class="form-group">
            <input type="number"
                   class="form-control"
                   name="pDiscount"
                   placeholder="Enter product discount"
                   required>
          </div>

          <div class="form-group">
            <input type="number"
                   class="form-control"
                   name="pQuantity"
                   placeholder="Enter product quantity"
                   required>
          </div>

          <!-- CATEGORY SELECT -->
          <div class="form-group">

            <select name="catId" class="form-control">

              <%
              CategoryDao cdao_modal =
                  new CategoryDao(FactoryProvider.getFactory());

              List<Category> list_modal =
                  cdao_modal.getCategories();

              for(Category c : list_modal){
              %>

              <option value="<%=c.getCategoryId()%>">
                <%=c.getCategoryTitle()%>
              </option>

              <% } %>

            </select>

          </div>

          <div class="form-group">
            <input type="file" name="pPic" required>
          </div>

          <div class="container text-center">
            <button class="btn btn-outline-success">
              Add Product
            </button>
          </div>

        </form>

      </div>

    </div>
  </div>
</div>



<!-- CART MODAL -->
<div class="modal fade" id="cart" tabindex="-1" role="dialog">

    <div class="modal-dialog modal-lg" role="document">

        <div class="modal-content">

            <div class="modal-header custom-bg text-white">

                <h5 class="modal-title">
                    Your Cart
                </h5>

                <button type="button"
                        class="close text-white"
                        data-dismiss="modal">

                    <span>&times;</span>

                </button>

            </div>

            <div class="modal-body">

                <div class="cart-body">

                </div>

            </div>

            <div class="modal-footer">

                <button type="button"
                        class="btn btn-secondary"
                        data-dismiss="modal">

                    Continue Shopping

                </button>

                <button type="button"
        onclick="window.location='checkout.jsp'"
        class="btn custom-bg text-white">

    Checkout

</button>

            </div>

        </div>

    </div>

</div>
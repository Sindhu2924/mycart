function add_to_cart(pid, pname, price) {

    let cart = localStorage.getItem("cart");

    if (cart == null) {
        let products = [];

        products.push({
            productId: pid,
            productName: pname,
            productQuantity: 1,
            productPrice: price
        });

        localStorage.setItem("cart", JSON.stringify(products));

    } else {
        let pcart = JSON.parse(cart);

        let oldProduct = pcart.find(item => item.productId == pid);

        if (oldProduct) {
            oldProduct.productQuantity++;
        } else {
            pcart.push({
                productId: pid,
                productName: pname,
                productQuantity: 1,
                productPrice: price
            });
        }

        localStorage.setItem("cart", JSON.stringify(pcart));
    }

    updateCart();
}

function updateCart() {

    let cartString = localStorage.getItem("cart");

    let cart = JSON.parse(cartString);

    if (cart == null || cart.length == 0) {

        $(".cart-items").html("( 0 )");

        $(".cart-body").html("<h3>Cart does not have any items</h3>");

        $(".checkout-btn").attr('disabled', true);

    }
    else {

        $(".cart-items").html(`( ${cart.length} )`);

        let table = `
        <table class='table'>
            <thead class='thead-light'>
                <tr>
                    <th>Item Name</th>
                    <th>Price</th>
                    <th>Quantity</th>
                    <th>Total Price</th>
                    <th>Action</th>
                </tr>
            </thead>
        `;

        let totalPrice = 0;

        cart.map((item) => {

            table += `
                <tr>
                    <td>${item.productName}</td>
                    <td>${item.productPrice}</td>
                    <td>${item.productQuantity}</td>
                    <td>${item.productQuantity * item.productPrice}</td>

                    <td>
                        <button onclick="deleteItemFromCart(${item.productId})"
                        class="btn btn-danger btn-sm">

                        Remove

                        </button>
                    </td>
                </tr>
            `;

            totalPrice += item.productPrice * item.productQuantity;

        });

        table += `
            <tr>
                <td colspan='5' class='text-right font-weight-bold'>
                    Total Price : ${totalPrice}
                </td>
            </tr>
        </table>
        `;

        $(".cart-body").html(table);

        $(".checkout-btn").attr('disabled', false);
    }
}
function deleteItemFromCart(pid)
{
    let cart = JSON.parse(localStorage.getItem('cart'));

    let newCart = cart.filter((item) => item.productId != pid);

    localStorage.setItem('cart', JSON.stringify(newCart));

    updateCart();

    location.reload();
}

function gotoCheckout()
{
    window.location = "checkout.jsp";
}
$(document).ready(function () {
    updateCart();
});
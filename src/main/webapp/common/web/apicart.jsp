<script type="text/javascript">

    $('a.add-wish').click(function (e) {
        e.preventDefault();
        // Your code here
        data = {
            phoneId: parseInt($(this).attr('val')),
            colorId: parseInt($(this).attr('val2')),
            capId: parseInt($(this).attr('val1')),
            quantity: 1,
            isSave: true

        }

        addCart(data, "/api/cart", 'wish');
    })
    $('.group-selectBTN').on('click', 'a.delete-cart', function (e) {
        e.preventDefault();
        data = {
            phoneId: parseInt($(this).attr('val')),
            colorId: parseInt($(this).attr('val2')),
            capId: parseInt($(this).attr('val1')),
            isSave: false

        }

        deleteCartFromTable(table, $(this), data, "/api/cart", 'cart');
    });

    $('.group-selectBTN').on('click', 'a.delete-wish', function (e) {
        e.preventDefault();
        data = {
            phoneId: parseInt($(this).attr('val')),
            colorId: parseInt($(this).attr('val2')),
            capId: parseInt($(this).attr('val1')),
            isSave: true
        }

        deleteCartFromTable(table, $(this), data, "/api/cart", 'wish');
    });

    $('#cart').on('click', 'a.delete-cart', function (e) {
        e.preventDefault();
        data = {
            phoneId: parseInt($(this).attr('val')),
            colorId: parseInt($(this).attr('val2')),
            capId: parseInt($(this).attr('val1')),
            isSave: false

        }

        deleteCart(data, "/api/cart", 'cart');
    });
    $('a.delete-wish').click(function (e) {
        e.preventDefault();
        // Your code here
        data = {
            phoneId: parseInt($(this).attr('val')),
            colorId: parseInt($(this).attr('val2')),
            capId: parseInt($(this).attr('val1')),
            isSave: true

        }

        deleteCart(data, "/api/cart", 'wish');
    })


    $('a.add-cart').click(function (e) {
        e.preventDefault();
        // Your code here
        data = {
            phoneId: parseInt($(this).attr('val')),
            colorId: parseInt($(this).attr('val2')),
            capId: parseInt($(this).attr('val1')),
            quantity: 1,
            isSave: false

        }
        addCart(data, "/api/cart", 'cart');

    })

</script>
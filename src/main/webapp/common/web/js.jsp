<script type="text/javascript" src="<c:url value='/lib/mdb4/js/jquery.min.js'/>"></script>
<script src="<c:url value='/lib/mdb4/js/popper.min.js'/>"></script>
<script src="<c:url value='/lib/mdb4/js/mdb.min.js'/>"></script>
<script src="<c:url value='/lib/mdb4/js/bootstrap.min.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/owl.carousel.min.js'/>"></script>
<script src="<c:url value='/js/scriptSp.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/product.js'/>"></script>
<script src="<c:url value='/lib/sweetAlert2/sweetalert2.js'/>"></script>
<script src="<c:url value='/lib/jquery.serializejson.js'/>"></script>
<script charset="UTF-8" type="text/javascript">


    function dele(data, url) {
        Swal.fire({
            title: 'Are you sure?',
            text: "You won't be able to revert this!",
            icon: 'warning',
            showCancelButton: true,
            confirmButtonColor: '#3085d6',
            cancelButtonColor: '#d33',
            confirmButtonText: 'Yes, delete it!'
        }).then((result) => {
            if (result.value === true) {
                $.ajax({
                    type: 'DELETE', url: url,
                    dataType: 'json',
                    contentType: 'application/json',
                    data: JSON.stringify(data)
                }).done(function (responseText) {
                    alert('Xóa Thành Công', 'success');
                    row.remove().draw();
                }).fail(function (jqXHR, status, error) {
                    alert('thất bại', 'warning')
                    if (jqXHR.status !== 500) {
                        warningAlert(jqXHR.responseText);
                    } else warningAlert("Xảy ra lỗi. <br/>Vui lòng liên hệ Admin để sửa lỗi.");
                })
            }
        })
    }

    function warningAlert(mes) {
        alert(mes, 'warning');
    }

    function errorAlert(mes) {
        alert(mes, 'error');
    }

    function update(data, url) {
        $.ajax({
            type: 'PUT', url: url,
            dataType: 'json',
            contentType: 'application/json',
            data: JSON.stringify(data)
        }).done(function (responseText) {
            data = responseText;
            if (data.type === 'success') {
                alert2('<span> thành công </span>', data.message, 'success');
            } else if (data.type === 'error') {
                alert2('<span> thất bại </span>', data.message, 'error');
            }
            if (data.url != null)
                window.location.href = data.url;
        }).fail(function (jqXHR, status, error) {
            alert('that bai', 'warning')
            if (jqXHR.status !== 500) {
                warningAlert('Lỗi liệu lỗi');
            } else warningAlert("Xảy ra lỗi. <br/>Vui lòng liên hệ Admin.");
        })
    }

    function alert2(title, mes, type) {
        Toast.fire({
            icon: type,
            title: title,
            html: mes,
        })
    }

    function add(data, url) {
        $.ajax({
            type: 'POST', url: url,
            dataType: 'json',
            miniType: "multipart/form-data",
            contentType: 'application/json;charset=utf-8',
            data: JSON.stringify(data),
            cache: false,
            // contentType: false,
            processData: false,
        }).done(function (responseText) {
            data = JSON.parse(responseText);
            console.log(data)
            if (data.type === 'success') {
                alert2("thành công", `<p>  ${data.message}  </p>`, 'success');

            } else if (data.type === 'error') {
                alert2('<span> thất bại </span>', `<p>  ${data.message}  </p>`, 'error');
            }
            if (data.url != null)
                window.location.href = data.url;
        }).fail(function (jqXHR, status, error) {
            alert('thất bại', 'warning')
            if (jqXHR.status !== 500) {
                warningAlert('Lỗi liệu lỗi');
            } else warningAlert("Xảy ra lỗi. <br/>Vui lòng liên hệ Admin.");
        })
    }

    function updateViewCart(responseText) {
        let total = responseText.total;
        let html = '';
        if (total > 0) {

            html += '<div class="dropdown-menu p-0" aria-labelledby="dropdownMenu4" style="background-color: #f7f4f4; transform: translateX(-200px) translateY(-4px); width: 550px !important;"><table class="table"><tbody>';
            responseText.cartItems.forEach(cartItem => {
                html += '<tr>';
                html += '<td style="vertical-align: middle"><a href="/phone-detail?id=' + cartItem.phoneId + '"><img style="width: 80px;height: 80px" src="' + cartItem.img + '" class="img-thumbnail"></a></td>';
                html += '<td style="vertical-align: middle;max-width: 150px;overflow-wrap: break-word"><a href="/phone-detail?id=' + cartItem.phoneId + '">' + cartItem.name + '</br> Màu: ' + cartItem.colorName + ' </a></td>';
                html += '<td style="vertical-align: middle" id="totalItem" class=""> x ' + cartItem.quantity + '</td>';
                html += '<td style="vertical-align: middle"><p style="text-decoration: line-through">' + cartItem.priceOr + '</p> ' + cartItem.priceSale + '</td>';
                html += '</tr>';
            });
            html += "</tbody></table><div><table class='table table-bordered m-0 '><tbody>";
            html += "<tr><td class='text-end'><strong>Sub-Total</strong></td><td id='or' class='text-end' style='text-decoration: line-through'>" + responseText.totalPriceOr + "</td></tr>";
            html += "<tr><td class=''><strong>Total</strong></td><td id='sale' class=''>" + responseText.totalPriceSale + "</td></tr>";
            html += "</tbody></table><p class='d-flex justify-content-end text-cart p-3'><a href='/carts'><strong class='text-danger'><i class='fa-solid fa-cart-shopping'></i> View Cart</strong></a> <a href='/cart'><strong class='text-danger'><i class='fa-solid fa-share'></i> Checkout</strong></a></p></div>";

        }
        return html;

    }

    updateView('cart');
    updateView('wish');

    function updateView(type) {

        $.ajax({
            type: 'GET', url: "/api/cart?name=" + type,
            dataType: 'json',
        }).done(function (responseText) {
            if (type === 'cart') {
                $('#cart').html("")
                $('#cart').html(updateViewCart(responseText));
            } else if (type === 'wish') {
                var badgeString = '<span class="badge badge-info ml-2">' + responseText + '</span>';
                $('#wish')[0].innerHTML = badgeString;
            }
        }).fail(function (jqXHR, status, error) {
            alert('thất bại', 'warning')
            if (jqXHR.status !== 500) {
                warningAlert('Lỗi liệu lỗi');
            } else warningAlert("Xảy ra lỗi. <br/>Vui lòng liên hệ Admin.");
        })


    }

    function addCart(data, url, type) {
        console.log(JSON.stringify(data))
        $.ajax({
            type: 'POST', url: url,
            dataType: 'json',
            contentType: 'application/json;charset=utf-8',
            data: JSON.stringify(data),
        }).done(function (responseText) {
            updateView(type);


            alert("thành công", 'success');
        }).fail(function (jqXHR, status, error) {
            alert('thất bại', 'warning')
            if (jqXHR.status !== 500) {
                warningAlert('Lỗi liệu lỗi');
            } else warningAlert("Xảy ra lỗi. <br/>Vui lòng liên hệ Admin.");
        })
    }


    function deleteCart(data, url, type) {
        Swal.fire({
            title: 'Are you sure?',
            text: "You won't be able to revert this!",
            icon: 'warning',
            showCancelButton: true,
            confirmButtonColor: '#3085d6',
            cancelButtonColor: '#d33',
            confirmButtonText: 'Yes, delete it!'
        }).then((result) => {
            if (result.value === true) {
                $.ajax({
                    type: 'DELETE', url: url,
                    dataType: 'json',
                    contentType: 'application/json;charset=utf-8',
                    data: JSON.stringify(data)
                }).done(function (responseText) {
                    updateView(type);
                    alert('Xóa Thành Công', 'success');
                }).fail(function (jqXHR, status, error) {
                    alert('thất bại', 'warning')
                    if (jqXHR.status !== 500) {
                        warningAlert(jqXHR.responseText);
                    } else warningAlert("Xảy ra lỗi. <br/>Vui lòng liên hệ Admin để sửa lỗi.");
                })
            }
        })
    }

    function deleteCartFromTable(table, current, data, url, type) {
        Swal.fire({
            title: 'Are you sure?',
            text: "You won't be able to revert this!",
            icon: 'warning',
            showCancelButton: true,
            confirmButtonColor: '#3085d6',
            cancelButtonColor: '#d33',
            confirmButtonText: 'Yes, delete it!'
        }).then((result) => {
            if (result.value === true) {
                var row = table.row(current.parents('tr'));
                $.ajax({
                    type: 'DELETE', url: url,
                    dataType: 'json',
                    contentType: 'application/json;charset=utf-8',
                    data: JSON.stringify(data)
                }).done(function (responseText) {

                    if (type === 'cart') {
                        if (Object.keys(JSON.parse(responseText)).length == 0) {
                            $('#pay').html("");
                        } else {
                            $('#tt1').text(responseText.totalPriceOr);
                            $('#tt2').text(responseText.totalPriceSale);
                            $('#totalItem2').text(responseText['total']);
                        }
                        updateView('cart');

                    } else if (type === 'wish') {
                        if (Object.keys(JSON.parse(responseText)).length === 0) {
                            $('#wish').html("")
                        } else {
                            updateView('wish');
                        }
                    }
                    row.remove().draw();
                    alert('Xóa Thành Công', 'success');
                }).fail(function (jqXHR, status, error) {
                    alert('thất bại', 'warning')
                    if (jqXHR.status !== 500) {
                        warningAlert(jqXHR.responseText);
                    } else warningAlert("Xảy ra lỗi. <br/>Vui lòng liên hệ Admin để sửa lỗi.");
                })
            }
        })
    }


    function alert(title, type) {
        Toast.fire({
            icon: type,
            title: title
        })
    }


</script>
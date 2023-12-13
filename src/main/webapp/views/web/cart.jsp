<%@ page import="vn.edu.hcmuaf.fit.api.users.User" %>
<%@ page import="vn.edu.hcmuaf.fit.helper.format.FormatTime" %>
<%@ page import="java.util.List" %>
<%@ page import="vn.edu.hcmuaf.fit.api.phoneColor.PhoneColor" %>
<%@ page import="vn.edu.hcmuaf.fit.api.cartItems.Carts" %>
<%@ page import="vn.edu.hcmuaf.fit.api.cartItems.CartItem" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="vn.edu.hcmuaf.fit.constant.Variable" %>
<%@ page import="vn.edu.hcmuaf.fit.api.colors.Color" %>
<%@ page import="vn.edu.hcmuaf.fit.api.phones.Phone" %>
<%@ page import="vn.edu.hcmuaf.fit.helper.format.FormatMoney" %>
<%@ page import="vn.edu.hcmuaf.fit.api.phoneCap.PhoneCap" %>
<%@ page import="vn.edu.hcmuaf.fit.until.CookieUntil" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@include file="/common/taglib.jsp" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>

    <content tag="local_style">
        <link rel="stylesheet" href="/lib/mdb4/css/addons/datatables.min.css">
        <style>
            .number-input input[type="number"] {
                -webkit-appearance: textfield;
                -moz-appearance: textfield;
                appearance: textfield;
            }

            .number-input input[type=number]::-webkit-inner-spin-button,
            .number-input input[type=number]::-webkit-outer-spin-button {
                -webkit-appearance: none;
            }

            .number-input {
                display: flex;
                justify-content: space-around;
                align-items: center;
            }

            .number-input button {
                -webkit-appearance: none;
                background-color: transparent;
                border: none;
                align-items: center;
                justify-content: center;
                cursor: pointer;
                margin: 0;
                position: relative;
            }

            .number-input button:before,
            .number-input button:after {
                display: inline-block;
                position: absolute;
                content: '';
                height: 2px;
                transform: translate(-50%, -50%);
            }

            .number-input button.plus:after {
                transform: translate(-50%, -50%) rotate(90deg);
            }

            .number-input input[type=number] {
                text-align: center;
            }

            .number-input.number-input {
                border: 1px solid #ced4da;
                width: 10rem;
                border-radius: .25rem;
            }

            .number-input.number-input button {
                width: 2.6rem;
                height: .7rem;
            }

            .number-input.number-input button.minus {
                padding-left: 10px;
            }

            .number-input.number-input button:before,
            .number-input.number-input button:after {
                width: .7rem;
                background-color: #495057;
            }

            .number-input.number-input input[type=number] {
                max-width: 4rem;
                padding: .5rem;
                border: 1px solid #ced4da;
                border-width: 0 1px;
                font-size: 1rem;
                height: 2rem;
                color: #495057;
            }

            @media not all and (min-resolution: .001dpcm) {
                @supports (-webkit-appearance: none) and (stroke-color:transparent) {

                    .number-input.def-number-input.safari_only button:before,
                    .number-input.def-number-input.safari_only button:after {
                        margin-top: -.3rem;
                    }
                }
            }
        </style>
    </content>
</head>

<body>

<button type="button" class="btn btn-danger btn-floating " id="btn-back-to-top" style=" position: fixed;
  bottom: 20px;
  right: 20px;
  display: none;">
    <i class="fas fa-arrow-up"></i>
</button>
<!--Main Navigation-->

<%
    Carts carts = (Carts) session.getAttribute(Variable.Global.CART.toString());
    User user = (User) session.getAttribute(Variable.Global.USER.toString());
%>
<div id="emptyCartModal" class="modal" tabindex="-1" role="dialog">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">Thông báo</h5>
                <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                    <span aria-hidden="true">&times;</span>
                </button>
            </div>
            <div class="modal-body">
                <p>Bạn chưa có Cerificate nào để có thể mua hàng. Bạn có muốn chuyển đến trang tạo Certificate không?</p>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-primary" onclick="window.location.href='/user-profile#panel25#show5'">Yes</button>
                <button type="button" class="btn btn-secondary" data-dismiss="modal">No</button>
            </div>
        </div>
    </div>
</div>

<main class="my-5">
    <div class="container">
        <div id="breadcrumb"></div>
        <section class="mb-4">
            <div class="row">
                <div class="col-12">
                    <div class="card">
                        <div class="card-header text-danger text-uppercase     ">
                            <div class="d-flex justify-content-between   align-items-center  ">
                                <strong>giỏ hàng</strong>
                                <span> <%=(user == null) ? "Số lượng trong giỏ hàng: " + carts.getAll(false).size() : (user.nearBuy() != null) ? ("Ngày cuối thêm vào: " + FormatTime.format(user.nearBuy(), false)) : ""%></span>
                            </div>
                        </div>

                        <div class="card-body">
                            <%
                                List<CartItem> cartItems = carts.getAll(false);
                                if (cartItems.size() != 0) {
                            %>

                            <table id="dtMaterialDesignExample" class="table " cellspacing="0"
                                   width="100%">
                                <thead>
                                <tr>
                                    <th scope="col">Tên sản phẩm</th>
                                    <th scope="col">Hình ảnh</th>
                                    <th scope="col">Màu sắc</th>
                                    <th scope="col">Giá</th>
                                    <th scope="col">Số lượng</th>
                                    <th scope="col">Trạng thái</th>
                                    <th scope="col">Thao tác</th>
                                </tr>
                                </thead>
                                <tbody>
                                <%
                                    for (int i = 0; i < cartItems.size(); i++
                                    ) {
                                        Phone phone = cartItems.get(i)._phone();
                                        PhoneColor phoneColor = cartItems.get(i)._phoneColor();
                                        PhoneCap phoneCap = cartItems.get(i)._phoneCap();
                                %>

                                <tr>

                                    <td class="align-middle justify-content-center" style="max-width: 15%;">
                                        <%=phoneCap.buildName()  %>
                                    </td>
                                    <td><img style="width: 70px; height: 70px;"
                                             src="<%=phoneColor.getImage()%>"
                                             alt=""></td>
                                    <td class="align-middle justify-content-center">
                                        <select class="colorIdU" val="<%=cartItems.get(i).getPhoneId()%>"
                                                val2="<%=cartItems.get(i).getColorId()%>" name="colorIdU"
                                                val1="<%=cartItems.get(i).getCapId()%>"
                                        >
                                            <%
                                                List<Color> colors = carts.colors(cartItems.get(i));
                                                for (Color pc : colors
                                                ) {
                                            %>
                                            <option value="<%=pc.getId()%>" <%=(pc.getId() == cartItems.get(i).getColorId()) ? "selected" : ""%> ><%=pc.getName()%>
                                            </option>
                                            <%
                                                }
                                            %>
                                        </select>
                                    </td>
                                    <td class="align-middle justify-content-center" id="price"
                                        val="<%=cartItems.get(i).totalSale() %>"><%= FormatMoney.format(cartItems.get(i).totalSale()) %>
                                    </td>
                                    <td class="align-middle justify-content-center">


                                        <!-- Material input -->
                                        <div class="md-form">
                                            <input id="mount_<%=i%>" val="<%=cartItems.get(i).getPhoneId()%>"
                                                   val2="<%=cartItems.get(i).getColorId()%>"
                                                   val1="<%=cartItems.get(i).getCapId()%>"
                                                   class="quantity form-control-sm" min="1" name="numN"
                                                   value="<%=cartItems.get(i).getQuantity()%>"
                                                   type="number">
                                            <label for="mount_<%=i%>">Số lượng</label>
                                        </div>
                                    </td>
                                    <td class="align-middle justify-content-center"><%=phone.getPhoneCap2(CookieUntil.get("tinh", request)).getStatus()%>
                                    </td>
                                    <td class="justify-content-center align-middle group-selectBTN">
                                        <a val="<%=cartItems.get(i).getPhoneId()%>"
                                           val2="<%=cartItems.get(i).getColorId()%>"
                                           val1="<%=cartItems.get(i).getCapId()%>"
                                           class="add-wish ILB mr-3"
                                           style="display: inline-block; cursor: pointer;">
                                            <i class="fa-regular fa-heart mr-1"></i>
                                            Yêu thích
                                        </a>
                                        <div class="ILB" style="display: inline-block; cursor: pointer;">
                                            <a val="<%=cartItems.get(i).getPhoneId()%>"
                                               val2="<%=cartItems.get(i).getColorId()%>"
                                               val1="<%=cartItems.get(i).getCapId()%>"

                                               class="delete-cart ILB mr-3"
                                               style="display: inline-block; cursor: pointer;">
                                                <i class="fa-regular fa-trash-can mr-1"></i>
                                                Xóa
                                            </a>
                                        </div>
                                        <div class="ILB" style="display: inline-block; cursor: pointer;">
                                            <a href="/phone-detail?colorId=<%=cartItems.get(i).getColorId()%>&id=<%=cartItems.get(i).getPhoneId()%>&capId=<%=cartItems.get(i).getCapId()%>"
                                               class="ILB mr-3"
                                               style="display: inline-block; cursor: pointer;">
                                                <i class="fa-solid fa-up-right-from-square mr-1"></i>
                                                Tới
                                            </a>
                                        </div>
                                    </td>

                                </tr>


                                <%
                                    }

                                %>
                                </tbody>
                            </table>

                            <%

                            } else {

                            %>

                            <div class=" text-center d-flex justify-content-center align-items-center ">
                                <a href="/" class="btn btn-danger btn-lg px-5">shopping</a>
                            </div>
                            <%}%>
                        </div>
                    </div>
                </div>


            </div>

        </section>
        <%
            if
            (
                    carts.getAll(false).size() != 0
            ) {
        %>
        <section class="mb-5">
            <div class="row">
                <div class="col-4 ml-auto">
                    <div class="card " id="pay">
                        <div class="card-header red-text  text-center">
                            <h5 class="font-weight-500 my-1 text-uppercase">tổng giỏ hàng</h5>
                        </div>
                        <div class="card-body ">
                            <table class="table table-bordered table-striped mb-0">
                                <tbody>
                                <tr>
                                    <th scope="row">Tổng số lượng</th>
                                    <td id="totalItem2"><%=carts.total()%>
                                    </td>
                                </tr>
                                <tr>
                                    <th scope="row">Tạm tính</th>
                                    <td id="tt1"><%=
                                    FormatMoney.format(carts
                                            .
                                            totalOr())%>
                                    </td>
                                </tr>
                                <tr>
                                    <th>Tổng tiền</th>
                                    <td id="tt2"><%= FormatMoney.format(carts
                                            .
                                            totalSale()) %>
                                    </td>
                                </tr>
                                </tbody>
                            </table>
                            <hr>
                            <a class="btn btn-danger waves-effect btn-lg btn-block" type="submit"
                               href="/checkout">đặt hàng</a>
                        </div>
                    </div>
                </div>
            </div>
        </section>
        <%}%>
    </div>
</main>

<content tag="local_script">
    <script>
        window.onload = function () {
            if ('${showNoCertificateModal}' === 'true') {
                $('#emptyCartModal').modal('show'); // Sử dụng ID của modal bạn đã tạo
            }
        };
    </script>

    <script src="/lib/mdb4/js/addons/datatables.min.js"></script>
    <script>
        let table;
        $(document).ready(function () {
            table = $('#dtMaterialDesignExample').DataTable({
                "paging": true,
                "pagingType": "full_numbers"
            });

            function updatePay() {
                $("div.loading").show();
                $.ajax({
                    type: 'GET', url: "/api/cart?name=cart",
                    dataType: 'json',
                }).done(function (responseText) {
                    // if (colorIdU != null) {
                    //     $('.colorIdU').attr('val2', colorIdU)
                    //     $('#mount').attr('val2', colorIdU)
                    // }
                    $('#tt1').text(responseText.totalPriceOr);
                    $('#tt2').text(responseText.totalPriceSale);
                    $('#totalItem2').text(responseText['total']);
                }).fail(function (jqXHR, status, error) {
                    alert('thất bại', 'warning')
                    if (jqXHR.status !== 500) {
                        warningAlert('Lỗi liệu lỗi');
                    } else warningAlert("Xảy ra lỗi. <br/>Vui lòng liên hệ Admin.");
                })


            }

            function updateCart(data, url, colorIdU) {
                $("div.loading").show();
                $.ajax({
                    type: 'PUT', url: url,
                    dataType: 'json',
                    contentType: 'application/json;charset=utf-8',
                    data: JSON.stringify(data),
                }).done(function (responseText) {
                    //
                    if (colorIdU != null)
                        window.location.reload();
                    updatePay();
                    //
                    updateView('cart');
                    // alert("thành công", 'success');


                }).fail(function (jqXHR, status, error) {
                    alert('thất bại', 'warning')
                    if (jqXHR.status !== 500) {
                        warningAlert('Lỗi liệu lỗi');
                    } else warningAlert("Xảy ra lỗi. <br/>Vui lòng liên hệ Admin.");
                })
            }

            $('.colorIdU').on('change', function () {
                // $("#colors").val($(this).find(":checked").val());
                data = [{
                    phoneId: parseInt($(this).attr('val')),
                    colorId: parseInt($(this).attr('val2')),
                    capId: parseInt($(this).attr('val1')),
                    quantity: parseInt($('input[name="numN"]').val()),
                    isSave: false

                },
                    {
                        phoneId: parseInt($(this).attr('val')),
                        capId: parseInt($(this).attr('val1')),
                        colorId: parseInt($(this).find(":checked").val()),
                        quantity: parseInt($('input[name="numN"]').val()),
                        isSave: false

                    },]
                updateCart(data, "/api/cart", parseInt($(this).find(":checked").val()));
            });
            $('input[name=numN]').on('input', function () {
                let inputVal = $(this).val();
                if (inputVal && !isNaN(inputVal)) {
                    // Code xử lý khi input là số và khác null hoặc rỗng
                    $(this).attr('value', inputVal);
                    data = [{
                        phoneId: parseInt($(this).attr('val')),
                        colorId: parseInt($(this).attr('val2')),
                        capId: parseInt($(this).attr('val1')),
                        isSave: false

                    },
                        {
                            phoneId: parseInt($(this).attr('val')),
                            colorId: parseInt($(this).attr('val2')),
                            capId: parseInt($(this).attr('val1')),
                            quantity: parseInt(inputVal),
                            isSave: false

                        },]
                    updateCart(data, "/api/cart", null);
                }

            });


            $('#dtMaterialDesignExample_wrapper').find('label').each(function () {
                $(this).parent().append($(this).children());
            });
            $('#dtMaterialDesignExample_wrapper .dataTables_filter').find('input').each(function () {
                const $this = $(this);
                $this.attr("placeholder", "Search");
                $this.removeClass('form-control-sm');
            });
            $('#dtMaterialDesignExample_wrapper .dataTables_length').addClass('d-flex flex-row');
            $('#dtMaterialDesignExample_wrapper .dataTables_filter').addClass('md-form');
            $('#dtMaterialDesignExample_wrapper select').removeClass(
                'custom-select custom-select-sm form-control form-control-sm');
            $('#dtMaterialDesignExample_wrapper select').addClass('mdb-select');
            $('#dtMaterialDesignExample_wrapper .mdb-select').materialSelect();
            $('#dtMaterialDesignExample_wrapper .dataTables_filter').find('label').remove();
            $('#dtMaterialDesignExample_paginate .pagination').addClass('pg-red');

        });


    </script>

    <%@include file="/common/web/apicart.jsp" %>
</content>
</body>

</html>

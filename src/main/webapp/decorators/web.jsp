<%@ page import="vn.edu.hcmuaf.fit.until.SessionUntil" %>
<%@ page import="java.util.List" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@include file="/common/taglib.jsp" %>
<%@ page buffer="8192kb" %>
<!DOCTYPE html >
<html>
<head>
    <meta charset="UTF-8" content="">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><dec:title default="Trang chủ"/></title>
    <%@include file="/common/web/css.jsp" %>
    <dec:getProperty property="page.local_style"/>
    <style>
        .vi-custom-class {
            text-transform: none;
            font-family: Arial Unicode MS, sans-serif;
            font-size: 16px;
            font-weight: normal;
        }


        .dropdown-toggle::after {
            content: unset !important;
        }

        .head .dropdown:hover .dropdown-menu {
            display: block;
            z-index: 999;
        }

        .dropdown-item:hover {
            background-color: #dc3545 !important;
        }

        .dropdown-toggle::after {
            content: unset !important;
        }

        .head .dropdown:hover .dropdown-menu {
            display: block;
            z-index: 999;
            width: 400%;
        }

        .dropdown-item:hover {
            background-color: #dc3545 !important;
        }

        .over-suggest {
            position: fixed;
            right: 0;
            left: 0;
            bottom: 0;
            opacity: 0.7 !important;
            visibility: visible !important;
            background-color: rgba(0, 0, 0, .7);
            width: 100%;
            height: 100%;
            transition: all .3s;
            z-index: 98;
        }

        .text-cart strong:hover {
            color: #dc3545 !important;
        }

        .loading, .loader {
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background-color: rgba(0, 0, 0, 0.5);
            z-index: 9999;
            display: none;
        }

        .loading img, .loader img {
            position: absolute;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
        }

    </style>
</head>
<body>
<!-- header -->
<div id="layer" style="opacity: 0; visibility: hidden;" class=""></div>
<div class="loading">
    <img src="../js/loading.gif" alt="Loading...">
</div>

<div class="loader">
    <img src="../js/loading3.gif" alt="Loading...">
</div>
<%
    String tinh = CookieUntil.get("tinh", request);
    String huyen = CookieUntil.get("huyen", request);
    String xa = CookieUntil.get("xa", request);


    List<String> errors = (List<String>) SessionUntil.get(request, "errors");
    StringBuffer currentUrl = request.getRequestURL();

    String requestURI = request.getRequestURI();
    String queryString = request.getQueryString();

    if (queryString != null) {
        requestURI += "?" + queryString;
        currentUrl.append("?").append(queryString);
    }
%>
<%@include file="/common/web/header.jsp" %>

<div class="container">
    <%@include file="/common/web/breadcrumb.jsp" %>
</div>
<dec:body/>

<!-- footer -->
<%@ include file="/common/web/footer.jsp" %>
<!-- footer -->
<%@include file="/common/web/js.jsp" %>

<dec:getProperty property="page.local_script"/>

<script type="text/javascript">
    Fancybox.bind('[data-fancybox="gallery"]', {
        Slideshow: {
            progressParentEl: (slideshow) => {
                return slideshow.instance.container;
            }
        },
        Toolbar: {
            display: {
                left: ["infobar"],
                middle: [
                    "zoomIn",
                    "zoomOut",
                    "toggle1to1",
                    "rotateCCW",
                    "rotateCW",
                    "flipX",
                    "flipY",
                ],
                right: ["slideshow", "thumbs", "close"],
            },
        },
        Thumbs: {
            type: "classic",
        }, Hash: false,
    });


    function checkPasswordMatch() {
        var password = document.getElementById("password");
        var repassword = document.getElementById("repassword");

        if (password.value !== repassword.value) {
            repassword.setCustomValidity("Mật khẩu nhập lại không chính xác");
            return false;
        } else {
            repassword.setCustomValidity("");
            return true;
        }
    }


    var isLoading = false;

    $(window).on('beforeunload', function () {
        isLoading = true;
        // Hiển thị biểu tượng tải
        $('.loader').show();
    });


    $(document).ready(function () {
        // Ẩn biểu tượng tải sau khi trang web đã tải hoàn tất

        isLoading = false;
        $('.loader').fadeOut('slow')
    });

    $(window).on('unload', function () {
        if (isLoading) {
            $('.loader').fadeOut('slow')
        }
    });

    $(window).on('load', function () {
        // clearTimeout(loaderTimeout);

        isLoading = false;
        $('.loader').fadeOut('slow')

    });


    // $(document).ready(function () {
    //
    //
    //     $(document).ajaxStart(function () {
    //         $("div.loading").show();
    //     }).ajaxStop(function () {
    //         $("div.loading").hide();
    //     });
    // });

    const Toast = Swal.mixin({
        toast: true,
        position: 'top-end',
        showConfirmButton: false,
        timer: 7000,
        showCloseButton: true,
        timerProgressBar: true,
        didOpen: (toast) => {
            toast.addEventListener('mouseenter', Swal.stopTimer)
            toast.addEventListener('mouseleave', Swal.resumeTimer)
        }
    })
    <%


    if (SessionUntil.get(request, "message") != null) { %>


    Toast.fire({
        icon: '<%=SessionUntil.get(request,"type") %>',
        title: '<%=SessionUntil.get(request,"message") %>'
    })

    <%

            SessionUntil.delItem(request, "message");
        }

    %>


    $(document).ready(function () {
        // $('.mdb-select').materialSelect();
        $(window).on('load', function () {
            var d = $(location).attr('href');
            if (d.endsWith("#show") == true) $('#modal_show').modal();
            if (d.endsWith("#show3") == true) $('#modal_city').modal();

            <% if (errors != null && !errors.isEmpty()) { %>
            window.history.replaceState("", "", "#show");
            $('#modal_show').modal();
            <% } %>
            login2();
        });

        function login2() {
            $('#modal_show').on('hide.bs.modal', function () {
                window.history.replaceState("", "", "<%=requestURI%>");
            });
            $("#btn-login").click(function () {
                window.history.replaceState("", "", "<%=requestURI%>#show");
                $('#modal_show').modal();
            });
            $('#modal_city').on('hide.bs.modal', function () {
                window.history.replaceState("", "", "<%=requestURI%>");
            });
            $("#btn_city").click(function () {
                window.history.replaceState("", "", "<%=requestURI%>#show3");
                $('#modal_city').modal();
            });

        }


        $('.hethang').on('click', function (e) {
            alert('đã hết hàng', 'error')
        })
        $(function () {
            $('.material-tooltip-main').tooltip({
                template: '<div class="tooltip md-tooltip"><div class="tooltip-arrow md-arrow"></div><div class="tooltip-inner md-inner"></div></div>'
            });
        })
        $(function () {
            $('.material-tooltip-email').tooltip({
                template: '<div class="tooltip md-tooltip-email"><div class="tooltip-arrow md-arrow"></div><div class="tooltip-inner md-inner-email"></div></div>'
            });
        })
        const provinceId4 = <%=tinh%>;
        const districId4 = <%=huyen%>;
        const wardCode4 = <%=xa%>;

        getTinh2();


        function getTinh2() {
            $.ajax({
                url: "/AgencyController/tinh",
                type: "GET",
            }).done(function (responseText) {
                let data = responseText.data;
                let html = '';
                for (let i = 0; i < data.length; i++) {
                    html += '<option value="' + data[i].ProvinceID + '" ' + (provinceId4 === data[i].ProvinceID ? "selected" : "") + ' >' + data[i].ProvinceName + '</option>';
                }
                $('#tinh2').html("");
                $('#tinh2').html(html);
                getHuyen2($('#tinh2 option:selected').val());
                $('#tinh2').materialSelect();
            }).fail(function (jqXHR, status, error) {
                alert('that bai', 'warning')
                if (jqXHR.status !== 500) {
                    warningAlert('Lỗi liệu lỗi');
                } else warningAlert("Xảy ra lỗi. <br/>Vui lòng liên hệ Admin.");
            });
        }

        function getHuyen2(huyen) {
            $.ajax({
                url: "/AgencyController/huyen?tinh=" + huyen,
            }).done(function (responseText) {
                let data = responseText.data;
                let html = '';
                for (let i = 0; i < data.length; i++) {
                    html += '<option value="' + data[i].DistrictID + '" ' + (districId4 === data[i].DistrictID ? "selected" : "") + ' >' + data[i].DistrictName + '</option>';
                }
                $('#huyen2').html("");
                $('#huyen2').html(html);
                getXa2($('#huyen2 option:selected').val());
                // $('.mdb-select').materialSelect();
                $('#huyen2').materialSelect();
            }).fail(function (jqXHR, status, error) {
                alert('that bai', 'warning')
                if (jqXHR.status !== 500) {
                    warningAlert('Lỗi liệu lỗi');
                } else warningAlert("Xảy ra lỗi. <br/>Vui lòng liên hệ Admin.");
            });
        }

        function getXa2(xa) {
            $.ajax({
                url: "/AgencyController/xa?huyen=" + xa,
            }).done(function (responseText) {
                let data = responseText.data;
                let html = '';
                for (let i = 0; i < data.length; i++) {
                    html += '<option value="' + data[i].WardCode + '" ' + (wardCode4 === data[i].WardCode ? "selected" : "") + ' >' + data[i].WardName + '</option>';
                }
                $('#xa2').html("");
                $('#xa2').html(html);

                $('#xa2').materialSelect();
                // $('.mdb-select').materialSelect();
            }).fail(function (jqXHR, status, error) {
                alert('that bai', 'warning')
                if (jqXHR.status !== 500) {
                    warningAlert('Lỗi liệu lỗi');
                } else warningAlert("Xảy ra lỗi. <br/>Vui lòng liên hệ Admin.");
            });
        }

        $('#huyen2').on('change', function (e) {
            let id = $(this).val();
            getXa2(id);

        })
        $('#tinh2').on('change', function (e) {
            let id = $(this).val();
            getHuyen2(id);

        })


        $('form#form_city').on('submit', function (e) {
            e.preventDefault();
            // $("div.loading").show();
            var form = $(this);
            var j = {};
            j = form.serializeJSON();
            $.ajax({
                type: 'POST', url: "/save-location",
                data: j,
            }).done(function (responseText) {
                $('#modal_city').modal('hide')
                window.location.reload();
            }).fail(function (jqXHR, status, error) {
                alert('thất bại', 'warning')
                if (jqXHR.status !== 500) {
                    warningAlert('Lỗi liệu lỗi');
                } else warningAlert("Xảy ra lỗi. <br/>Vui lòng liên hệ Admin.");
            })

        })


        $(window).on('load', function () {
            var d = $(location).attr('href');
            if (d.endsWith("#show") == true) $('#modal_show').modal();
            <% if (errors != null && !errors.isEmpty()) { %>
            window.history.replaceState("", "", "<%=currentUrl%>#show");
            $('#modal_show').modal();
            <% } %>
        });

        function login() {
            $('#modal_show').on('hide.bs.modal', function () {
                window.history.replaceState("", "", "/home");
            });
            $("#show button").click(function () {
                window.history.replaceState("", "", "/home" + "#show");
                $('#modal_show').modal();
            });

        }

        $('#lsdh').click(function () {
            // when the user is not logged in, pop up the login popup and then when logged in, pass the url to /user-profile#panel22 check with a session variable
            $.ajax({
                url: "/UserAPI",
                type: "GET",
                dataType: "json",
                contentType: 'application/json',
            }).done(function (responseText) {
                console.log(responseText.logined)
                if (responseText.logined) {
                    window.location.href = "/user-profile#panel22";
                } else {
                    $('#modal_show').modal('show');
                }
            }).fail(function (jqXHR, status, error) {
                alert('that bai', 'warning')
                if (jqXHR.status !== 500) {
                    warningAlert('Lỗi liệu lỗi');
                } else warningAlert("Xảy ra lỗi. <br/>Vui lòng liên hệ Admin.");
            })
        })


    })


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
                $("div.loading").show();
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
                }).always(function () {
                    $("div.loading").hide();
                });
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
        $("div.loading").show();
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
        }).always(function () {
            $("div.loading").hide();
        });
    }

    function alert2(title, mes, type) {
        Toast.fire({
            icon: type,
            title: title,
            html: mes,
        })
    }

    function add(data, url) {
        $("div.loading").show();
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
        }).always(function () {
            $("div.loading").hide();
        });
    }

    $('#search_ajax').on('focus', function () {
        $('#layer').addClass('over-suggest');
        ajaxSearch($(this).val());
    });

    function buildViewSearch(responseText) {

        if (responseText.key === "") {

            var html6 = '';
            responseText.data.str.forEach(e => {

                html6 += ' <tr style="border-radius: 5%;  "> <td style="vertical-align: middle; width: 30%;"> <a href="/phone-filter?search=' + e + '" >' + e + '   </td></tr>'
            })

            $('#nospace').html(html6)

            $('#table_hang').css('display', 'none')
            $('#table_nospace').css('display', 'block')
            $('#table_noresult').css('display', 'none')
            $('#table_dong').css('display', 'none')
            $('#str').css('display', 'none')
            // $('#table_result').css('display','block')
            var body = '';
            responseText.data.phones.forEach(e => {
                body += '<tr style="border-radius: 5%;"><td style="vertical-align: middle; width: 30%;"><a href="/phone-detail?id=' + e.id + '&capId=' + e.capId + '" ><img style="width: 80px; height: 80px;" src="' + e.img + '" class="img-thumbnail"></a></td><td style="vertical-align: middle; max-width: 150px; overflow-wrap: break-word;"><a style="font-size: large; font-weight: 800;" href="/phone-detail?id=' + e.id + '&capId=' + e.capId + '">' + e.name + '</a><br><span class="text-danger" style="font-size: large;">' + e.priceOr + ' ₫</span><span class="ml-2" style="text-decoration: line-through;">' + e.priceSale + ' ₫</span></td></tr>';

            });
            $('#search_result').html(body);
            $('#table_result').css('display', 'block')

        } else {

            $('#table_nospace').css('display', 'none')

            if (responseText.length === 0) {

                $('#noresult').html('<tr style=" border-radius: 5%; "> <td> ' + responseText.key + ' </td> </tr>');
                $('#table_hang').css('display', 'none')
                $('#table_dong').css('display', 'none')
                $('#str').css('display', 'none')
                $('#table_noresult').css('display', 'block')
                $('#table_nospace').css('display', 'none')
                $('#table_result').css('display', 'none')

            } else {
                $('#table_noresult').css('display', 'none')

                $('#table_hang').css('display', 'block')

                $('#table_dong').css('display', 'block')
                $('#str').css('display', 'block')
                $('#table_result').css('display', 'block')


                var html3 = '';
                var html4 = '';


                if (responseText.data.models.length > 0) {
                    responseText.data.models.data.forEach(e => {
                        html3 += '<tr style=" border-radius: 5%; "> <td> <a href="/phone-filter?modelCheck=' + e.id + '&brandCheck=' + e.brandId + '">' + e.name + ' </a> </td> </tr>'
                    })

                    $('#models').html(html3)
                }

                responseText.data.brands.forEach(e => {
                    html4 += '<tr style=" border-radius: 5%; "> <td> <a href="/phone-filter?brandId="' + e.id + '>' + e.name + '</a> </td> </tr>'
                })

                $('#brands').html(html4)
                var html2 = '';
                responseText.data.str.forEach(e => {


                    html2 += ' <tr style="border-radius: 5%;  "> <td style="vertical-align: middle; width: 30%;"><a href="/phone-filter?search=' + e + '"> ' + e + ' </a>  </td></tr>'


                })

                $('#str tbody').html(html2)


                // var head =    '<table id="search-result" class="table" style="display: none; width: 90%; position: absolute; top: 100%; left: 0; overflow: hidden; border-radius: 1%; border: none; background: whitesmoke;"><tbody style="border-radius: 5%;">'
                var body = '';
                responseText.data.phones.forEach(e => {
                    body += '<tr style="border-radius: 5%;"><td style="vertical-align: middle; width: 30%;"><a href="/phone-detail?id=' + e.id + '" ><img style="width: 80px; height: 80px;" src="' + e.img + '" class="img-thumbnail"></a></td><td style="vertical-align: middle; max-width: 150px; overflow-wrap: break-word;"><a style="font-size: large; font-weight: 800;" href="/phone-detail?id=1">' + e.name + '</a><br><span class="text-danger" style="font-size: large;">' + e.priceOr + ' ₫</span><span class="ml-2" style="text-decoration: line-through;">' + e.priceSale + ' ₫</span></td></tr>';

                });


                $('#search_result').html(body);
            }
        }
    }

    //
    $('#search_ajax').on('keyup', function (e) {
        ajaxSearch($(this).val())
    })

    function ajaxSearch(val) {
        $.ajax({
            type: 'GET', url: "/api/search?key=" + val,
            dataType: 'json',
        }).done(function (responseText) {
            console.log(responseText)
            buildViewSearch(responseText)

            $('#search_box').css('visibility', 'visible');


        }).fail(function (jqXHR, status, error) {
            alert('thất bại', 'warning')
            if (jqXHR.status !== 500) {
                warningAlert('Lỗi liệu lỗi');
            } else warningAlert("Xảy ra lỗi. <br/>Vui lòng liên hệ Admin.");
        })

    }

    $('#search_ajax').on('blur', function () {
        $('#search_box').css('visibility', 'hidden');
        $('#layer').removeClass('over-suggest');

    });

    function updateViewCart(responseText) {
        let total = responseText.total;
        let html = '';
        if (total > 0) {
            $('header .fa-shopping-cart').addClass('fa-shake')
            html += '<div class="dropdown-menu p-0"  style="background-color: whitesmoke; transform: translateX(-160px) translateY(-15px); width: 530px !important;"><table class="table"><tbody>';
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
            html += "</tbody></table><p class='d-flex justify-content-end text-cart p-3'><a class=\"px-2 \" href='/carts'><strong class='text-danger'><i class='fa-solid fa-cart-shopping'></i> View Cart</strong></a> <a class=\"px-2 \" href='/checkout'><strong class='text-danger'><i class='fa-solid fa-share'></i> Checkout</strong></a></p></div>";

        } else $('header .fa-shopping-cart').removeClass('fa-shake')
        return html;

    }

    updateView('cart');
    updateView('wish');

    function updateView(type) {
        $("div.loading").show();
        $.ajax({
            type: 'GET', url: "/api/cart?name=" + type,
            dataType: 'json',
        }).done(function (responseText) {
            if (type === 'cart') {
                $('#cart').html("")
                $('#cart').html(updateViewCart(responseText));
            } else if (type === 'wish') {
                if (responseText > 0) {

                    $(' header .fa-heart').addClass('fa-beat')
                    var badgeString = '<span class="badge badge-info ml-2">' + responseText + '</span>';
                    $('#wish')[0].innerHTML = badgeString;
                } else {
                    $(' header .fa-heart').removeClass('fa-beat')
                }
            }
        }).fail(function (jqXHR, status, error) {
            alert('thất bại', 'warning')
            if (jqXHR.status !== 500) {
                warningAlert('Lỗi liệu lỗi');
            } else warningAlert("Xảy ra lỗi. <br/>Vui lòng liên hệ Admin.");
        }).always(function () {
            $("div.loading").hide();
        });


    }

    function updateView2() {
        $("div.loading").show();
        $.ajax({
            type: 'GET', url: "/api/cart?name=wish",
            dataType: 'json',
        }).done(function (responseText) {
            $('#mount_wish').text("Số lượng yêu thích: " + responseText);
        }).fail(function (jqXHR, status, error) {
            alert('thất bại', 'warning')
            if (jqXHR.status !== 500) {
                warningAlert('Lỗi liệu lỗi');
            } else warningAlert("Xảy ra lỗi. <br/>Vui lòng liên hệ Admin.");
        }).always(function () {
            $("div.loading").hide();
        });


    }

    function addCart(data, url, type) {
        $("div.loading").show();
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
        }).always(function () {
            $("div.loading").hide();
        });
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
                $("div.loading").show();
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
                }).always(function () {
                    $("div.loading").hide();
                });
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
                $("div.loading").show();
                var row = table.row(current.parents('tr'));
                $.ajax({
                    type: 'DELETE', url: url,
                    dataType: 'json',
                    contentType: 'application/json;charset=utf-8',
                    data: JSON.stringify(data)
                }).done(function (responseText) {

                    if (type === 'cart') {

                        // updateView('cart');
                        // updateView2('cart');
                        window.location.reload();
                    } else if (type === 'wish') {
                        updateView('wish');
                        updateView2();
                        row.remove().draw();
                    }

                    alert('Xóa Thành Công', 'success');
                }).fail(function (jqXHR, status, error) {
                    alert('thất bại', 'warning')
                    if (jqXHR.status !== 500) {
                        warningAlert(jqXHR.responseText);
                    } else warningAlert("Xảy ra lỗi. <br/>Vui lòng liên hệ Admin để sửa lỗi.");
                }).always(function () {
                    $("div.loading").hide();
                });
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

<dec:getProperty property="page.local_cart"/>
</body>
</html>
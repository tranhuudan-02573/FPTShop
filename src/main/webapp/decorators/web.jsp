<%@ page import="vn.edu.hcmuaf.fit.until.SessionUntil" %>
<%@ page import="java.util.Map" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.ArrayList" %>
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
            width: 400%;
        }

        .dropdown-item:hover {
            background-color: #dc3545 !important;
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
    <%if (SessionUntil.get(request, "message") != null) { %>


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
            login();
        });

        function login() {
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

        function getAccessToken2() {
            let data1 = {
                email: "20130218@st.hcmuaf.edu.vn",
                password: "@Bc12345"
            };

            return new Promise(function (resolve, reject) {
                $.ajax({
                    url: "http://140.238.54.136/api/auth/login",
                    type: "POST",
                    dataType: "json",
                    contentType: 'application/json',
                    data: JSON.stringify(data1)
                }).done(function (responseText) {
                    resolve(responseText['token_type'] + " " + responseText['access_token']);
                }).fail(function (jqXHR, status, error) {
                    alert('that bai', 'warning')
                    if (jqXHR.status !== 500) {
                        warningAlert('Lỗi liệu lỗi');
                    } else warningAlert("Xảy ra lỗi. <br/>Vui lòng liên hệ Admin.");
                    reject(error);
                });
            });
        }


        const provinceId4 = <%=idTinh%>;
        const districId4 = <%=idHuyen%>;
        const wardCode4 = <%=idXa%>;

        getTinh2();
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
        function getTinh2() {
            getAccessToken2().then(function (token) {
                $.ajax({
                    url: "http://140.238.54.136/api/province",
                    headers: {
                        "Authorization": token
                    },
                    type: "GET",
                    dataType: "json",
                    contentType: 'application/json'
                }).done(function (responseText) {
                    if (responseText.original.status === 200) {
                        let data = responseText.original.data;
                        let html = '';
                        for (let i = 0; i < data.length; i++) {
                            html += '<option value="' + data[i].ProvinceID + '" ' + (provinceId4 === data[i].ProvinceID ? "selected" : "") + ' >' + data[i].ProvinceName + '</option>';
                        }
                        $('#tinh2').html("");
                        $('#tinh2').html(html);
                        getHuyen2($('#tinh2 option:selected').val());
                        $('#tinh2').materialSelect();
                        // $('#name_tinh').text("")
                        // $('#name_tinh').text($('#tinh2 option:selected').text())
                        // $('.mdb-select').materialSelect();
                    }
                }).fail(function (jqXHR, status, error) {
                    alert('that bai', 'warning')
                    if (jqXHR.status !== 500) {
                        warningAlert('Lỗi liệu lỗi');
                    } else warningAlert("Xảy ra lỗi. <br/>Vui lòng liên hệ Admin.");
                });
            }).catch(function (error) {
                console.error(error);
            });
        }

        // $('.mdb-select').materialSelect();
        function getHuyen2(huyen) {
            getAccessToken2().then(function (token) {
                $.ajax({
                    url: "http://140.238.54.136/api/district",
                    headers: {
                        "Authorization": token
                    },
                    data: {
                        provinceID: huyen
                    },
                    type: "GET",
                    dataType: "json",
                    contentType: 'application/json'
                }).done(function (responseText) {
                    if (responseText.original.status === 200) {
                        let data = responseText.original.data;
                        let html = '';
                        for (let i = 0; i < data.length; i++) {
                            html += '<option value="' + data[i].DistrictID + '" ' + (districId4 === data[i].DistrictID ? "selected" : "") + ' >' + data[i].DistrictName + '</option>';
                        }
                        $('#huyen2').html("");
                        $('#huyen2').html(html);
                        getXa2($('#huyen2 option:selected').val());
                        // $('.mdb-select').materialSelect();
                        $('#huyen2').materialSelect();
                    }
                }).fail(function (jqXHR, status, error) {
                    alert('that bai', 'warning')
                    if (jqXHR.status !== 500) {
                        warningAlert('Lỗi liệu lỗi');
                    } else warningAlert("Xảy ra lỗi. <br/>Vui lòng liên hệ Admin.");
                });
            }).catch(function (error) {
                console.error(error);
            });
        }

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


        function getXa2(xa) {
            getAccessToken2().then(function (token) {
                $.ajax({
                    url: "http://140.238.54.136/api/ward",
                    headers: {
                        "Authorization": token
                    },
                    data: {
                        districtID: xa
                    },
                    type: "GET",
                    dataType: "json",
                    contentType: 'application/json'
                }).done(function (responseText) {
                    if (responseText.original.status === 200) {
                        let data = responseText.original.data;
                        let html = '';
                        for (let i = 0; i < data.length; i++) {
                            html += '<option value="' + data[i].WardCode + '" ' + (wardCode4 === data[i].WardCode ? "selected" : "") + ' >' + data[i].WardName + '</option>';
                        }
                        $('#xa2').html("");
                        $('#xa2').html(html);

                        $('#xa2').materialSelect();
                        // $('.mdb-select').materialSelect();
                    }
                }).fail(function (jqXHR, status, error) {
                    alert('that bai', 'warning')
                    if (jqXHR.status !== 500) {
                        warningAlert('Lỗi liệu lỗi');
                    } else warningAlert("Xảy ra lỗi. <br/>Vui lòng liên hệ Admin.");
                });
            }).catch(function (error) {
                console.error(error);
            });
        }


        $('#huyen2').on('change', function (e) {
            let id = $(this).val();
            getXa2(id);

        })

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

    function updateViewCart(responseText) {
        let total = responseText.total;
        let html = '';
        if (total > 0) {
            $('header .fa-shopping-cart').addClass('fa-shake')
            html += '<div class="dropdown-menu p-0"  style="background-color: #f7f4f4; transform: translateX(-200px) translateY(-4px); width: 550px !important;"><table class="table"><tbody>';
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
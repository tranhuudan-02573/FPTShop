<%@ page import="vn.edu.hcmuaf.fit.controller.api.users.User" %>
<%@ page import="java.util.List" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.cartItems.CartItem" %>
<%@ page import="vn.edu.hcmuaf.fit.constant.Variable" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.cartItems.Carts" %>
<%@ page import="vn.edu.hcmuaf.fit.until.SessionUntil" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.phones.Phone" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.phoneCap.PhoneCap" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.phoneColor.PhoneColor" %>
<%@ page import="vn.edu.hcmuaf.fit.helper.FormatMoney" %>
<%@ page import="vn.edu.hcmuaf.fit.until.CookieUntil" %>
<%@ page import="java.util.Map" %>
<%@ page import="vn.edu.hcmuaf.fit.until.TranportUntil" %>
<%@ page import="java.net.URISyntaxException" %>
<%@ page import="vn.edu.hcmuaf.fit.helper.FormatTime" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@include file="/common/taglib.jsp" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
</head>
<body>
<main>
    <%
        User user = (User) session.getAttribute(Variable.Global.USER.toString());
        Carts carts = (Carts) SessionUntil.get(request, Variable.Global.CART.toString());
        String tinh2 = CookieUntil.get("tinh", request);
        String huyen2 = CookieUntil.get("huyen", request);
        String xa2 = CookieUntil.get("xa", request);
//        int idTinh2 = user != null ? user.getProvinceID() : Integer.parseInt(tinh2);
//        int idHuyen2 = user != null ? user.getDistrictID() : Integer.parseInt(huyen2);
//        String idXa2 = user != null ? user.getWardCode() : xa2;

    %>

    <div class="container mx-auto">
        <section class="my-5 dark-grey-text">
            <div class="row">
                <div class="col-lg-7">
                    <div class="card">
                        <div class="card-header red-text  text-center">
                            <h5 class="font-weight-500 my-1 text-uppercase">Thông tin khách hàng</h5>
                        </div>
                        <div class="card-body">
                            <form id="checkout-form" action="/payment" method="post">
                                <div class="mb-2">
                                    <div class="my-2">
                                        <div class="form-check form-check-inline ">
                                            <input type="radio" class="form-check-input validate"
                                                   id="nam" value="true" required
                                                   name="gender"  <%=(user!=null)?(!user.isGender()?"checked":""):"checked"%>>
                                            <label class="form-check-label"
                                                   for="nam">Nam</label>
                                            <!-- Material inline 2 -->
                                        </div>
                                        <div class="form-check form-check-inline ">
                                            <input type="radio" class="form-check-input validate"
                                                   id="nu" value="false" required
                                                   name="gender"<%=(user!=null)?(user.isGender()?"checked":""):""%>>
                                            <label class="form-check-label"
                                                   for="nu">Nữ</label>
                                        </div>
                                    </div>
                                </div>
                                <!--Grid row-->
                                <div class="row my-4">
                                    <div class="col-6 m-0">
                                        <!-- Material input -->
                                        <div class="md-form m-0">
                                            <i class="fas fa-user prefix text-danger"></i>

                                            <input type="text" id="name" style="text-transform: capitalize"
                                                   class="form-control validate" name="cus-name"
                                                   pattern="^([a-zA-Z]+\s){1,}[a-zA-Z]+$"
                                                   title="tên phải 2 cụm trở lên" required
                                                   value="<%=(user!=null)?user.getName():""%>">
                                            <label for="name">Tên khách hàng</label>
                                        </div>
                                    </div>
                                    <div class="col-6 m-0">
                                        <!-- Material input -->
                                        <div class="md-form  m-0">
                                            <i class="fa-solid fa-phone prefix text-danger"></i>
                                            <input type="text" id="phone" class="form-control validate" name="cus-phone"
                                                   required pattern="^0\d{9}$"
                                                   title="số điện thoại phải bắt đầu là 0 và có 10 chữ số"
                                                   value="<%=(user!=null)?user.getPhone():""%>">
                                            <label for="phone">Số điện thoại</label>
                                        </div>
                                    </div>
                                </div>
                                <!--Grid row-->

                                <!--Username-->
                                <div class="md-form">
                                    <i class="fa-solid fa-envelope prefix text-danger"></i>
                                    <input type="text" id="email" required
                                           class="form-control validate" name="cus-email"
                                           value="<%=(user!=null)?user.getEmail():""%>">
                                    <label data-error="wrong" data-success="right" for="email">Email</label>
                                </div>
                                <div class="md-form">
                                    <i class="fa-solid fa-address-card prefix text-danger"></i>
                                    <input type="text" id="address" required
                                           class="form-control validate" name="cus-address"
                                           value="<%=(user!=null)?user.getAddress():""%>">
                                    <label for="address">Địa chỉ</label>
                                </div>
                                <select class="mdb-select md-form" data-value-type="number" name="ProvinceID"
                                        id="tinh">
                                </select>
                                <div class="md-form">
                                    <select class="mdb-select " data-value-type="number" name="DistrictID"
                                            id="huyen">
                                    </select>
                                </div>
                                <div class="md-form">
                                    <select class="mdb-select md-form" data-value-type="number" name="WardCode"
                                            id="xa">
                                    </select>
                                </div>
                                <div class="my-2">
                                    <input required type="checkbox" class="form-check-input "
                                           id="chekboxRules">

                                    <label data-error="wrong" data-success="right" class="form-check-label"
                                           for="chekboxRules">Tôi đã đồng ý với các điều khoản
                                        và điều kiện</label>
                                </div>
                                <div class="my-2">
                                    <input type="checkbox" class="form-check-input "
                                           id="safeTheInfo">
                                    <label class="form-check-label" for="safeTheInfo">Lưu thông tin đơn hàng</label>
                                </div>
                                <button type="submit" class="btn btn-danger waves-effect btn-lg btn-block"
                                >
                                    Thanh toán
                                </button>
                            </form>

                        </div>
                    </div>
                </div>
                <!--Grid column-->

                <!--Grid column-->
                <div class="col-lg-5 mb-4">


                    <!--Card-->
                    <div class="card ">
                        <div class="card-header red-text r text-center">
                            <h5 class="font-weight-500 my-1 text-uppercase">Tóm tắt đơn hàng</h5>
                        </div>
                        <!--Card content-->
                        <div class="card-body">

                            <%
                                List<CartItem> cartItems = carts.getAll(false);

                                for (CartItem c : cartItems
                                ) {
                                    Phone phone = c._phone();
                                    PhoneCap phoneCap = c._phoneCap();
                                    PhoneColor phoneColor = c._phoneColor();

                            %>
                            <dl class="row">
                                <dd class="col-sm-2">
                                    <img src="<%=phoneColor.getImg()%>" width="50px" height="50px"/>
                                </dd>
                                <dd class="col-sm-3">
                                    <%=phoneCap.buildName()%>
                                </dd>
                                <dd class="col-sm-2">
                                    <%=phoneColor._color().getName()%>
                                </dd>
                                <dd class="col-sm-3">
                                    <p style="text-decoration: line-through">
                                        <%=FormatMoney.format(phoneCap.getPriceOr())%>
                                    </p>
                                    <p>
                                        <%=FormatMoney.format(phoneCap.getPriceSale())%>
                                    </p>
                                </dd>
                                <dd class="col-sm-2">
                                    <%=c.getQuantity()%> Cái
                                </dd>
                            </dl>
                            </hr>
                            <%

                                }
                            %>

                            <hr>
                            <dl class="row">
                                <dt class="col-sm-8 text-info">
                                    Phí vận chuyển
                                </dt>
                                <dt class="col-sm-4 text-info" id="fee-ship">
                                    <%=FormatMoney.format(carts.totalFeeDefault(request))%>
                                </dt>
                                <dt class="col-sm-8 text-default">
                                    Thời gian vận chuyển
                                </dt>
                                <dt class="col-sm-4 text-default" id="time-ship">
                                    <%=FormatTime.format(carts.totalTimeDefault(request), false)%>
                                </dt>
                                <dt class="col-sm-8 text-secondary">
                                    Tổng số lượng
                                </dt>
                                <dt class="col-sm-4 text-secondary">
                                    <%=carts
                                            .
                                            total
                                                    (
                                                    )%> Cái
                                </dt>
                                <dt class="col-sm-8 text-unique">
                                    Tổng giá Gốc
                                </dt>
                                <dt class="col-sm-4 text-unique" style="text-decoration: line-through">
                                    <%=FormatMoney.format(carts
                                            .
                                            totalOr())
                                    %>
                                </dt>
                                <dt class="col-sm-8 text-warning ">
                                    Tổng Giảm giá
                                </dt>
                                <dt class="col-sm-4 text-warning ">
                                    <%=FormatMoney.format(carts
                                            .
                                            totalOr() - carts.totalSale())%>
                                </dt>
                                <dt class="col-sm-8 text-danger">
                                    Tổng Phải Thanh Toán
                                </dt>
                                <dt class="col-sm-4 text-danger " id="total-buy">
                                    <%=FormatMoney.format(carts.totalSale() + carts.totalFeeDefault(request))%>
                                </dt>
                            </dl>
                            <div class="input-group input-group-md mb-4 input-group-lg">
                                <input type="text" class="form-control " placeholder="Nhập mã giảm giá"
                                       aria-label="code"
                                       aria-describedby="button-addon2">
                                <div class="input-group-append">
                                    <button
                                            class="btn btn-md btn-outline-default m-0 px-3 py-2 z-depth-0 waves-effect"
                                            type="button" id="button-addon2">Áp dụng
                                    </button>
                                </div>
                            </div>


                        </div>

                    </div>

                </div>

            </div>

        </section>
    </div>

</main>

<content tag="local_script">
    <script src="//cdnjs.cloudflare.com/ajax/libs/numeral.js/2.0.6/numeral.min.js"></script>
    <script>


        function getAccessToken() {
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


        function getMin(tinh, huyen, xa) {

            return new Promise(function (resolve, reject) {

                $.ajax({
                    url: "/save-location?tinh=" + tinh + "&huyen=" + huyen + "&xa=" + xa,
                    type: 'GET'
                }).done(function (responseText) {

                    const result = {
                        huyen: responseText.huyen,
                        xa: responseText.xa
                    };
                    resolve(result);
                }).fail(function (jqXHR, status, error) {
                    alert('that bai', 'warning')
                    if (jqXHR.status !== 500) {
                        warningAlert('Lỗi liệu lỗi');
                    } else warningAlert("Xảy ra lỗi. <br/>Vui lòng liên hệ Admin.");
                    reject(error);
                });

            });
        }


        const districId =
            <%=huyen2%>;
        const wardCode =
            <%=xa2%>;
        const provinceId = <%=tinh2%>;


        function getTinh() {
            getAccessToken().then(function (token) {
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
                            html += '<option value="' + data[i].ProvinceID + '" ' + (provinceId === data[i].ProvinceID ? "selected" : "") + ' >' + data[i].ProvinceName + '</option>';
                        }
                        $('#tinh').html("");
                        $('#tinh').html(html);

                        getHuyen($('#tinh option:selected').val());
                        $('#tinh').materialSelect();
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

        getTinh()

        // function saveCookie(xa) {
        //     var j = {
        //         "location_tinh": $('#tinh option:selected').val(),
        //         "location_huyen": $('#huyen option:selected').val(),
        //         "location_xa": xa,
        //
        //     };
        //     $.ajax({
        //         type: 'POST', url: "/save-location",
        //         data: j,
        //     }).done(function (responseText) {
        //         window.location.reload();
        //     }).fail(function (jqXHR, status, error) {
        //         alert('thất bại', 'warning')
        //         if (jqXHR.status !== 500) {
        //             warningAlert('Lỗi liệu lỗi');
        //         } else warningAlert("Xảy ra lỗi. <br/>Vui lòng liên hệ Admin.");
        //     })
        // }


        function getTinh() {
            getAccessToken().then(function (token) {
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
                            html += '<option value="' + data[i].ProvinceID + '" ' + (provinceId === data[i].ProvinceID ? "selected" : "") + ' >' + data[i].ProvinceName + '</option>';
                        }
                        $('#tinh').html("");
                        $('#tinh').html(html);
                        getHuyen($('#tinh option:selected').val());
                        $('#tinh').materialSelect();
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

        function getHuyen(huyen) {
            getAccessToken().then(function (token) {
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
                            html += '<option value="' + data[i].DistrictID + '" ' + (districId === data[i].DistrictID ? "selected" : "") + ' >' + data[i].DistrictName + '</option>';
                        }
                        $('#huyen').html("");
                        $('#huyen').html(html);
                        $('#huyen').materialSelect();
                        getXa($('#huyen option:selected').val());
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

        $('#huyen').on('change', function (e) {
            let id = $(this).val();
            getXa(id);
            // saveCookie(id);
        })
        $('#xa').on('change', function (e) {
            let id = $(this).val();
            // console.log(id)
            // saveCookie(id);
            getFee($('#tinh option:selected').val(), $('#huyen option:selected').val(), String(id));
            getTimeShip($('#tinh option:selected').val(), $('#huyen option:selected').val(), String(id));
        })

        $('#tinh').on('change', function (e) {
            let id = $(this).val();
            getHuyen(id);
        })

        function getXa(xa) {
            getAccessToken().then(function (token) {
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
                            html += '<option value="' + data[i].WardCode + '" ' + (wardCode === data[i].WardCode ? "selected" : "") + ' >' + data[i].WardName + '</option>';
                        }
                        $('#xa').html("");
                        $('#xa').html(html);
                        $('#xa').materialSelect();
                        // saveCookie($('#xa option:selected').val());
                        getFee($('#tinh option:selected').val(), $('#huyen option:selected').val(), $('#xa option:selected').val());
                        getTimeShip($('#tinh option:selected').val(), $('#huyen option:selected').val(), $('#xa option:selected').val());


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

        function getTimeShip(tinh, huyen, xa) {
            Promise.all([getAccessToken(), getMin(tinh, huyen, xa)])
                .then(function (values) {
                    const token = values[0];
                    const rs = values[1];
                    return $.ajax({
                        url: "http://140.238.54.136/api/leadTime",
                        headers: {
                            "Authorization": token
                        },
                        data: JSON.stringify({
                            "from_district_id": rs.huyen,
                            "from_ward_id": rs.xa,
                            "to_district_id": parseInt($('#huyen option:selected').val()),
                            "to_ward_id": String($('#xa option:selected').val()),
                            "height": height,
                            "length": length,
                            "width": width,
                            "weight": weight
                        }),
                        type: "POST",
                        dataType: "json",
                        contentType: 'application/json'
                    });
                })
                .then(function (response) {
                    if (responseText.status === 200) {
                        let data = responseText.data[0];
                        let date = new Date(data.timestamp * 1000);

                        let day = String(date.getDate()).padStart(2, '0');
                        let month = String(date.getMonth() + 1).padStart(2, '0'); // Lưu ý: Tháng trong JavaScript được đánh số từ 0-11
                        let year = date.getFullYear();

                        let formattedDate = year + '-' + month + '-' + day;
                        $('#time-ship').html("")
                        $('#time-ship').html(formattedDate)
                    }
                })
                .catch(function (error) {
                    console.log(error);
                    alert('that bai', 'warning');
                    if (error.status !== 500) {
                        warningAlert('Lỗi liệu lỗi');
                    } else {
                        warningAlert("Xảy ra lỗi. <br/>Vui lòng liên hệ Admin.");
                    }
                });
        }


        const length = <%=carts.totalTran("L")%>;
        const weight = <%=carts.totalTran("We")%>;
        const width = <%=carts.totalTran("Wi")%>;
        const height = <%=carts.totalTran("H")%>;
        const total_buy = <%=carts.totalSale()%>;

        function getFee(tinh, huyen, xa) {
            Promise.all([getAccessToken(), getMin(tinh, huyen, xa)])
                .then(function (values) {
                    const token = values[0];
                    const rs = values[1];
                    return $.ajax({
                        url: "http://140.238.54.136/api/calculateFee",
                        headers: {
                            "Authorization": token
                        },
                        data: JSON.stringify({
                            "from_district_id": rs.huyen,
                            "from_ward_id": rs.xa,
                            "to_district_id": parseInt($('#huyen option:selected').val()),
                            "to_ward_id": String($('#xa option:selected').val()),
                            "height": height,
                            "length": length,
                            "width": width,
                            "weight": weight
                        }),
                        type: "POST",
                        dataType: "json",
                        contentType: 'application/json'
                    });
                })
                .then(function (response) {
                    if (response.status === 200) {
                        var data = response.data[0];
                        console.log(data.service_fee);
                        var fee = data.service_fee;
                        var total = total_buy + fee;
                        $('#fee-ship').html(numeral(fee).format('0,0').replaceAll(',', '.') + ' ₫');
                        $('#total-buy').html(numeral(total).format('0,0').replaceAll(',', '.') + ' ₫');
                    }
                })
                .catch(function (error) {
                    console.log(error);
                    alert('that bai', 'warning');
                    if (error.status !== 500) {
                        warningAlert('Lỗi liệu lỗi');
                    } else {
                        warningAlert("Xảy ra lỗi. <br/>Vui lòng liên hệ Admin.");
                    }
                });
        }

    </script>
</content>
</body>

</html>

<%@ page import="vn.edu.hcmuaf.fit.controller.api.users.User" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.orders.Order" %>
<%@ page import="java.util.List" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.orderDetail.OrderDetail" %>
<%@ page import="vn.edu.hcmuaf.fit.helper.FormatTime" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.cartItems.Carts" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.cartItems.CartItem" %>
<%@ page import="vn.edu.hcmuaf.fit.constant.Variable" %>
<%@ page import="vn.edu.hcmuaf.fit.helper.FormatMoney" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.phones.Phone" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.phoneCap.PhoneCap" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.phoneColor.PhoneColor" %>
<<<<<<< Updated upstream
<%@ page import="vn.edu.hcmuaf.fit.controller.api.historyLogin.HistoryLogin" %>
<%@ page import="java.sql.Timestamp" %>
<%@ page import="vn.edu.hcmuaf.fit.until.SessionUntil" %>
<%@ page import="java.util.Map" %>
<%@ page import="vn.edu.hcmuaf.fit.until.TranportUntil" %>
<%@ page import="java.net.URISyntaxException" %>
<%@ page import="vn.edu.hcmuaf.fit.until.CookieUntil" %>
=======
>>>>>>> Stashed changes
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
    </content>

</head>

<body>

<main>
    <%

        List<String> errors = (List<String>) request.getAttribute("errors");

        List<String> errors2 = (List<String>) SessionUntil.get(request, "errors2");

        User user = (User) session.getAttribute(Variable.Global.USER.toString());
        Carts carts = (Carts) session.getAttribute(Variable.Global.CART.toString());
        String name = (String) request.getAttribute("name");
        String address = (String) request.getAttribute("address");
        String email = (String) request.getAttribute("email");
        String phone = (String) request.getAttribute("phone");
        String birthD = (String) request.getAttribute("birthD");
        String provinceId = (String) request.getAttribute("ProvinceID");
        String wardCode = (String) request.getAttribute("WardCode");
        String districId = (String) request.getAttribute("DistrictID");
        Boolean gender = (Boolean) request.getAttribute("gender");

        String pass = (String) SessionUntil.get(request, "password");
        String log = (String) SessionUntil.get(request, "log");

    %>
    <%if (user != null) {%>
    <div class="modal fade" id="viewDetail" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel"
         aria-hidden="true">
        <div class="modal-dialog-scrollable modal-dialog modal-lg" role="document">
            <div class="modal-content">
                <!--Header-->
                <div class="modal-header">
                    <h4 class="modal-title" id="myModalLabel">thông tin chi tiết</h4>
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                        <span aria-hidden="true">×</span>
                    </button>
                </div>
                <!--Body-->
                <div class="modal-body">

                    <table class="table table-hover border">
                        <thead>

                        </thead>
                        <tbody>

                        <tr>
                            <th>order Id</th>
                            <td class="font-weight-normal align-left-10 order-id"></td>
                        </tr>
                        <tr>
                            <th>order detail Id</th>
                            <td class="font-weight-normal align-left-10 order-detail-id"></td>
                        </tr>
                        <tr>
                            <th>hình ảnh</th>
                            <td class="font-weight-normal align-left-10 img">
                                <img src="" alt="" class="img-fluid" width="50px" height="50px">
                            </td>
                        </tr>
                        <tr>
                            <th>name</th>
                            <td class="font-weight-normal align-left-10 name"></td>
                        </tr>
                        <tr>
                            <th>color</th>
                            <td class="font-weight-normal align-left-10 color"></td>
                        </tr>
                        <tr>
                            <th>quantity</th>
                            <td class="font-weight-normal align-left-10 quantity"></td>
                        </tr>
                        <tr>
                            <th>giá gốc</th>
                            <td class="font-weight-normal align-left-10 priceOr"></td>
                        </tr>
                        <tr>
                            <th>giá sale</th>
                            <td class="font-weight-normal align-left-10 priceSale"></td>
                        </tr>
                        <tr>
                            <th>tổng</th>
                            <td class="font-weight-normal align-left-10 total"></td>
                        </tr>
                        <tr>
                            <th>thông số</th>
                            <td class="font-weight-normal align-left-10 weight"></td>
                        </tr>
                        <tr>
                            <th>phí ship</th>
                            <td class="font-weight-normal align-left-10 fee"></td>
                        </tr>
                        <tr>
                            <th>ngày tạo đơn</th>
                            <td class="font-weight-normal align-left-10 time-create"></td>
                        </tr>
                        <tr>
                            <th>ngày giao</th>
                            <td class="font-weight-normal align-left-10 time-ship"></td>
                        </tr>
                        <tr>
                            <th>số điện thoại</th>
                            <td class="font-weight-normal align-left-10 phone"></td>
                        </tr>
                        <tr>
                            <th>địa chỉ</th>
                            <td class="font-weight-normal align-left-10 address"></td>
                        </tr>
                        <tr>
                            <th>nơi giao</th>
                            <td class="font-weight-normal align-left-10 address2"></td>
                        </tr>
                        <tr>
                            <th>tổng giảm giá</th>
                            <td class="font-weight-normal align-left-10 discount"></td>
                        </tr>
                        <tr>
                            <th>tổng số lượng</th>
                            <td class="font-weight-normal align-left-10 totalmount"></td>
                        </tr>
                        <tr>
                            <th>tổng chiều dài</th>
                            <td class="font-weight-normal align-left-10 length"></td>
                        </tr>
                        <tr>
                            <th>tổng cân nặng</th>
                            <td class="font-weight-normal align-left-10 weight2"></td>
                        </tr>
                        <tr>
                            <th>tổng chiều cao</th>
                            <td class="font-weight-normal align-left-10 height"></td>
                        </tr>
                        <tr>
                            <th>tổng chiều rộng</th>
                            <td class="font-weight-normal align-left-10 width"></td>
                        </tr>
                        <tr>
                            <th>trạng thái</th>
                            <td class="font-weight-normal align-left-10 status"></td>
                        </tr>
                        </tbody>
                    </table>

                </div>
                <!--Footer-->
                <div class="modal-footer">
                    <div id="huy2"></div>
                    <a href="" class="btn btn-danger text-uppercase" data-dismiss="modal">đóng</a>
                </div>
            </div>
        </div>
    </div>
    <div class="modal fade" id="modal_change_pass" tabindex="-1" role="dialog" aria-labelledby="myModalLabel"
         aria-hidden="true">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <form action="/change-pass" method="post" onsubmit="return checkPasswordMatch2()">
                    <div class="modal-header text-center">
                        <h4 class="modal-title w-100 font-weight-bold text-uppercase ">đổi mật khẩu tài khoản</h4>
                        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                            <span aria-hidden="true">&times;</span>
                        </button>
                    </div>
                    <div class="modal-body mx-3">
                        <%

                            if (errors2 != null && !errors2.isEmpty()) { %>
                        <div class="alert alert-warning alert-dismissible fade show" role="alert">
                            <% for (String error : errors2) { %> <strong><%= error %>
                        </strong> <br> <% } %>
                            <button type="button" class="close" data-dismiss="alert" aria-label="Close">
                                <span aria-hidden="true">&times;</span>
                            </button>
                        </div>
                        <%
                                SessionUntil.delItem(request, "errors2");
                            }

                        %>
                        <input type="hidden" id="tab" name="tab" value="">
                        <div class="md-form mb-5">
                            <i class="fas fa-envelope prefix grey-text text-danger"></i>
                            <input type="password" id="pass-old" required
                                   pattern="^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$"
                                   value="<%=pass!=null?pass:""%>"

                                   title="Password must be at least 8 characters long and contain at least one uppercase letter, one lowercase letter, one number, and one special character (@$!%*?&)"
                                   name="pass-old" class="form-control validate">
                            <label data-error="wrong" data-success="right" for="pass-old">Mật khẩu cũ</label>
                        </div>
                        <div class="md-form mb-5">
                            <i class="fas fa-lock prefix grey-text text-danger"></i>
                            <input type="password" id="password" name="pass-new" required
                                   pattern="^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$"
                                   title="Password must be at least 8 characters long and contain at least one uppercase letter, one lowercase letter, one number, and one special character (@$!%*?&)"
                                   class="form-control validate">
                            <label data-error="wrong" data-success="right" for="password">Mật khẩu mới</label>
                        </div>

                        <div class="md-form mb-4">
                            <i class="fas fa-repeat prefix grey-text text-danger"></i>
                            <input type="password" id="repassword" name="repass-new" required
                                   pattern="^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$"
                                   title="Password must be at least 8 characters long and contain at least one uppercase letter, one lowercase letter, one number, and one special character (@$!%*?&)"
                                   onblur="checkPasswordMatch2()" class="form-control validate">
                            <label data-error="Mật khẩu nhập lại không chính xác" data-success="right" for="repassword">Nhập
                                lại mật khẩu mới</label>

                        </div>
                        <div class="d-flex justify-content-between">
                            <!-- Material checked -->
                            <!-- Material checked -->
                            <div class="form-check p-0">
                                <input type="checkbox" class="form-check-input" name="log"
                                       id="log" <%=log!=null?(log.equals("on")?"checked":""):"checked"%>
                                >
                                <label class="form-check-label" for="log">Duy trì đăng nhập?</label>
                            </div>
                            <a href="/reset-pass" class="text-danger">Quên mật khẩu</a>
                        </div>
                    </div>
                    <div class="modal-footer d-flex justify-content-between">
                        <span> Đăng nhập tài khoản khác? <a href="/logout" class="text-danger">Thoát</a></span>
                        <button type="submit"
                                class="btn btn-danger waves-effect ">Thay đổi
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>
    <%}%>

    <div class="container">
        <div id="breadcrumb"></div>
        <section class="my-5">

            <div class="d-flex justify-content-between align-items-center">
                <ul class="nav nav-tabs" id="myTabProductList" role="tablist">
                    <%
                        if (user != null) {
                    %>
                    <li class="nav-item mr-2">
                        <a class="nav-link text-dark bg-light active" style="font-size: 15px;" id="info"
                           data-toggle="tab"
                           href="#panel21"
                           role="tab" aria-controls="panel21-tab" aria-selected="false">Thông tin người
                            dùng</a>
                    </li>

                    <li class="nav-item mr-2">

                        <a class="nav-link text-dark bg-light "
                           style="font-size: 15px;" id="history-order" data-toggle="tab"
                           href="#panel22"
                           role="tab" aria-controls="panel22-tab" aria-selected="false">Lịch sử mua hàng</a>
                    </li>

                    <li class="nav-item mr-2">
                        <a class="nav-link text-dark bg-light" id="history-login" style="font-size: 15px;"
                           data-toggle="tab"
                           href="#panel24"
                           role="tab" aria-controls="panel24-tab" aria-selected="false">Lịch sử đăng nhập</a>
                    </li>

                    <%}%>

                    <li class="nav-item mr-2">
                        <a class="nav-link text-dark bg-light <%=(user==null)?"active":""%> "
                           style="font-size: 15px;" id="wishlist" data-toggle="tab"
                           href="#panel23"
                           role="tab" aria-controls="panel23-tab" aria-selected="false">Danh sách yêu thích</a>
                    </li>
                </ul>
                <%
                    if (user != null) {%>
                <div class="">
                    <a class="btn btn-danger btn-sm float-right" href="/logout">Thoát</a>
                    <%
                        if (user.getMethod_pass()) {
                    %>
                    <a id="btn_change_pass"
                       class="btn btn-danger btn-sm float-right">Đổi mật khẩu
                    </a>
                    <%}%>
                </div>
                <%}%>
            </div>


            <div class="tab-content p-0" id="pills-tabContent">
                <%
                    if (user != null) {
                %>
                <div class="tab-pane fade show active" id="panel21" aria-labelledby="panel21-tab">
                    <div class="card">
                        <div class="card-header   ">
                            <h5 class="my-2 h5  text-danger d-inline-block">Ngày cập nhật cuối
<<<<<<< Updated upstream
                                cùng: <%=FormatTime.format(user.getUpdated_at(), false)%>
                            </h5>
                        </div>
                        <div class="card-body mx-4">
                            <%

                                if (errors != null && !errors.isEmpty()) { %>
                            <div class="alert alert-warning alert-dismissible fade show" role="alert">
                                <% for (String error : errors) { %> <strong><%= error %>
                            </strong> <br> <% } %>
                                <button type="button" class="close" data-dismiss="alert" aria-label="Close">
                                    <span aria-hidden="true">&times;</span>
                                </button>
                            </div>
                            <%
                                }

                            %>
                            <form action="/user-profile/change" method="post">
=======
                                cùng: <%=user.getUpdated_at()%>
                            </h5>
                        </div>
                        <div class="card-body mx-4">
                            <form>
>>>>>>> Stashed changes
                                <div class="row p-0">
                                    <div class="col-6 " style="padding-left: 0px !important;">
                                        <div class="md-form m-0 mb-4">
                                            <i class="fas fa-user prefix text-danger"></i>
<<<<<<< Updated upstream
                                            <input type="text" name="name" id="name" class="form-control" required
                                                   style="text-transform: capitalize"
                                                   pattern="^([a-zA-Z]+\s){1,}[a-zA-Z]+$"
                                                   title="tên phải 2 cụm trở lên"
                                                   value="<%=(name!=null)?name:((user.getName()!=null)?user.getName():"")%>">
                                            <label data-error="wrong" data-success="right" for="name">Tên đầy đủ</label>
=======
                                            <input type="text" name="name" id="name" class="form-control"
                                                   value="<%=(user.getName()!=null)?user.getName():""%>">
                                            <label for="name">Tên đầy đủ</label>
>>>>>>> Stashed changes
                                        </div>
                                        <div class="row mb-4">
                                            <div class="col-6">
                                                <div class="md-outline  input-with-post-icon datepicker">
                                                    <input placeholder="Select date"
<<<<<<< Updated upstream
                                                           value="<%=(birthD!=null?birthD:(user.getBirthD()!=null?FormatTime.format(user.getBirthD(),false):""))%>"
                                                           required
                                                           name="birthD"
                                                           id="birthD"
                                                           type="date"
                                                           class="form-control" autocomplete="false">
=======
                                                           name="birthD"
                                                           value="<%=  user.getBirthD()!=null?FormatTime.format(user.getBirthD(),false):""%>"

                                                           type="date" id="birthD"
                                                           class="form-control">
>>>>>>> Stashed changes
                                                </div>
                                            </div>
                                            <div class="col-6">
                                                <div class="form-check form-check-inline">
                                                    <input type="radio" class="form-check-input" id="nam"
                                                           name="gender" value="true"
<<<<<<< Updated upstream
                                                           data-value-type="number" <%=(gender!=null?(gender?"checked":""):((user.isGender())?"checked":""))%>>
=======
                                                           data-value-type="number" <%=(user.isGender())?"checked":""%>>
>>>>>>> Stashed changes
                                                    <label class="form-check-label" for="nam">Nam </label>
                                                </div>
                                                <div class="form-check form-check-inline">
                                                    <input type="radio" class="form-check-input" id="nu"
                                                           data-value-type="number"
                                                           name="gender"
<<<<<<< Updated upstream
                                                           value="false" <%=(gender!=null?(!gender?"checked":""):((!user.isGender())?"checked":""))%>>
=======
                                                           value="false" <%=(!user.isGender())?"checked":""%>>
>>>>>>> Stashed changes
                                                    <label class="form-check-label" for="nu">Nữ</label>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="md-form m-0 mb-4">
                                            <i class="fa-solid  prefix fa-address-card text-danger "></i>
                                            <input type="text" name="address" id="address" class="form-control"
<<<<<<< Updated upstream
                                                   required
                                                   value="<%=(address!=null?address:(user.getAddress()!=null?user.getAddress():""))%>">
                                            <label data-error="wrong" data-success="right" for="address">địa chỉ</label>
                                        </div>
                                        <select class="mdb-select md-form" data-value-type="number" name="ProvinceID"
                                                id="tinh">
=======
                                                   value="<%=user.getAddress()!=null?user.getAddress():""%>">
                                            <label for="address">địa chỉ</label>
                                        </div>
                                        <select class="mdb-select md-form" id="tinh">

>>>>>>> Stashed changes
                                        </select>

                                    </div>
                                    <div class="col-6" style="padding: 0px !important;">
                                        <div class="md-form m-0 mb-4">

                                            <i class="fa-solid prefix fa-envelope text-danger"></i>
                                            <input type="email" name="email" id="email" class="form-control"
                                                   required
                                                   value="<%=(email!=null?email:((user.getEmail()!=null)?user.getEmail():""))%>">
                                            <label data-error="wrong" data-success="right" for="email">Email</label>
                                        </div>
                                        <div class="md-form m-0 mb-4">

                                            <i class="fa-solid prefix fa-phone text-danger"></i>
                                            <input type="text" id="phone" class="form-control"
                                                   pattern="^0\d{9}$"
                                                   title="số điện thoại phải bắt đầu là 0 và có 10 chữ số"
                                                   required
                                                   value="<%=(phone!=null?phone:((user.getPhone()!=null)?user.getPhone():""))%>"
                                                   name="phone">
                                            <label data-error="wrong" data-success="right" for="phone">Số điện
                                                thoại</label>
                                        </div>
<<<<<<< Updated upstream
                                        <select class="mdb-select md-form" data-value-type="number" name="DistrictID"
                                                id="huyen">
                                        </select>
                                        <select class="mdb-select md-form" data-value-type="number" name="WardCode"
                                                id="xa">
=======
                                        <select class="mdb-select md-form" id="huyen">

                                        </select>
                                        <select class="mdb-select md-form" id="xa">

>>>>>>> Stashed changes
                                        </select>

                                    </div>
                                </div>
                                <div class="text-center">
<<<<<<< Updated upstream
                                    <button type="submit" class="btn btn-danger waves-effect">Cập nhật</button>
=======
                                    <a type="submit" class="btn btn-danger waves-effect">Cập nhật</a>
>>>>>>> Stashed changes
                                </div>
                            </form>
                        </div>

                    </div>
                </div>
                <div class="tab-pane fade  " id="panel22" role="panel22"
                     aria-labelledby="panel22-tab">

                    <div class="card">
                        <div class="card-header">

                            <h5 class="my-2 text-danger  h5 d-inline-block">
                                <%=(user.nearBuy() != null) ? "Ngày mua cuối cùng: " + FormatTime.format(user.nearBuy(), false) : "Bạn chưa mua sản phẩm nào" %>
                            </h5>
                        </div>

                        <div class="card-body">
                            <% List<Order> orders = user._orders();
                                if (orders != null && !orders.isEmpty()) {%>
                            <table id="dtMaterialDesignExample" class="table " cellspacing="0" width="100%">
                                <thead>
                                <tr>
                                    <th scope="col">Mã đơn hàng</th>
                                    <th scope="col"> Sản phẩm</th>
                                    <th scope="col">Giá</th>
                                    <th scope="col">Ngày đặt mua</th>
                                    <th scope="col"> Trạng thái</th>
                                    <th scope="col"> thao tác</th>
                                </tr>
                                </thead>
                                <tbody>

                                <%


<<<<<<< Updated upstream
                                    for (int i = 0; i < orders.size(); i++
=======
                                    for (Order o : orders
>>>>>>> Stashed changes
                                    ) {
                                        List<OrderDetail> orderDetails = orders.get(i)._orderDetails();
                                        for (int j = 0; j < orderDetails.size(); j++
                                        ) {
<<<<<<< Updated upstream
                                            PhoneColor pc = orderDetails.get(j).getPhoneColor();
                                            Phone p = pc._phone();
                                            PhoneCap phc = orderDetails.get(j).getPhoneCap();
=======
                                            PhoneColor pc = od.getPhoneColor();
                                            Phone p = pc._phone();
                                            PhoneCap phc = od.getPhoneCap();
>>>>>>> Stashed changes


                                %>
                                <tr>
                                    <th scope="row" class="align-middle text-primary"><%=orders.get(i).getId()%>
                                    </th>
                                    <td style="width: 30%;">
                                        <a href="" style="width: 50px;" class="float-left">
                                            <img class="object-fit d-block w-100"
                                                 src="<%=pc.getImg()%>"
                                                 alt="">
                                        </a>
                                        <div style="margin-left: 60px;">
                                            <a href=""
                                               class="text-truncate w-50 text-truncate text-wrap text-break text-ellipsis overflow-hidden"><%=phc.buildName()%>
                                            </a>
                                            <div class="d-block mb-1 ">
                                                <a href="/phone-detail?id=<%=p.getId()%>&colorId=<%=pc.getColorId()%>&capId=<%=phc.getCapId()%>"
                                                   class="mt-1 pr-2 d-inline-block text-primary">Xem chi
                                                    tiết</a>
                                            </div>

                                        </div>
                                    </td>
                                    <td class="text-danger">
<<<<<<< Updated upstream
                                        <p style="text-decoration: line-through"><%=FormatMoney.format(orderDetails.get(j).getPriceOr())%>
                                        </p>
                                        <p><%=FormatMoney.format(orderDetails.get(j).getPriceSale())%>
                                        </p>

                                    </td>
                                    <td><%=FormatTime.format(orderDetails.get(j).getCreated_at(), false)%>
=======
                                        <%=FormatMoney.format(od.getPriceOr())%>
                                        </br>
                                        <%=FormatMoney.format(od.getPriceSale())%>
                                    </td>
                                    <td><%=FormatTime.format(od.getCreated_at(), false)%>
>>>>>>> Stashed changes
                                    </td>
                                    <td class="text-danger">
                                        <%=orders.get(i).getStatus()%>
                                    </td>


                                    <td class="text-danger">
                                        <%
                                            if (new Timestamp(System.currentTimeMillis()).before(orders.get(i).getTimeTran()) && orders.get(i).getTranportId() != null && orders.get(i).getStatus().equalsIgnoreCase("Đang vận chuyển")) {
                                                if (j == 0) {%>
                                        <a
                                                class="huy"
                                                val="<%=orders.get(i).getId()%>"><i
                                                class="fa-solid fa-circle-minus"></i>
                                            Hủy vận chuyển
                                        </a>
                                        <%
                                                }
                                            }
                                        %>
                                        <a val="<%=orderDetails.get(j).getId()%>" class="xem-order"> <i
                                                class="fa-solid fa-arrows-to-eye"></i>
                                            chi tiết </a>
                                    </td>

                                </tr>
                                <%
                                        }
                                    }
                                %>
                                </tbody>
                            </table>
                            <%} else {%>
                            <div class=" text-center d-flex justify-content-center align-items-center ">
                                <a href="/phone-filter"
                                   class="btn btn-danger btn-lg px-5 ">Mua sắm</a>
                            </div>

                            <%}%>
                        </div>

                    </div>

                </div>
<<<<<<< Updated upstream
=======
                <%

                    }
                %>
>>>>>>> Stashed changes

                <div class="tab-pane fade  " id="panel24" role="panel24" aria-labelledby="panel24-tab">
                    <div>

                    </div>
                    <div class="card">
                        <div class="card-header">
                            <h5 class="my-2 h5 text-danger d-inline-block">Ngày đăng nhập cuối
                                cùng: <%=FormatTime.format(user.nearLogin(), false)%>
                            </h5>
                            <a class="btn btn-danger btn-sm float-right" id="delete-log-all">Xóa tất cả</a>
                        </div>
                        <div class="card-body">
                            <% List<HistoryLogin> hl = user._historyLogin();
                                if (hl != null && !hl.isEmpty()) {
                            %>
                            <table id="dtMaterialDesignExample3" class="table " cellspacing="0" width="100%">
                                <thead>
                                <tr>
                                    <th scope="col">User-Agent</th>
                                    <th scope="col">Ip</th>
                                    <th scope="col">Thiết bị</th>
                                    <th scope="col">Trình duyệt</th>
                                    <th scope="col">Vào lúc</th>

                                    <th scope="col">Thao tác</th>

                                </tr>
                                </thead>
                                <tbody>
                                <%
                                    for (HistoryLogin h : hl
                                    ) {

                                %>
                                <tr>

                                    <td class="align-middle justify-content-center"><%=h.getUserAgent()%>
                                    </td>
                                    <td class="justify-content-center align-middle"><%=h.getIp()%>
                                    </td>
                                    <td class="justify-content-center align-middle"><%=h.getDevice()%>
                                    </td>
                                    <td class="justify-content-center align-middle"><%=h.getBrowser()%>
                                    </td>
                                    <td class="justify-content-center align-middle"><%=h.getCreated_at()%>
                                    </td>
                                    <td class="justify-content-center align-middle">

                                        <a> <i class="fa-regular fa-trash-can mr-1" val="<%=h.getId()%>"></i>
                                            Xóa</a>
                                    </td>

                                </tr>

                                <%}%>
                                </tbody>
                            </table>
                            <%} else {%>
                            <div class="alert alert-warning alert-dismissible fade show" role="alert">
                                <strong>Bạn chưa có lần đăng nhập nào</strong>
                                <button type="button" class="close" data-dismiss="alert" aria-label="Close">
                                    <span aria-hidden="true">&times;</span>
                                </button>
                            </div>
                            <%}%>
                        </div>
                    </div>
                </div>
                <%

                    }
                %>

                <div class="tab-pane fade  <%=(user==null)?"show active":""%>" id="panel23" role="panel23"
                     aria-labelledby="panel23-tab">
                    <div class="card">

                        <%
<<<<<<< Updated upstream
                            List
                                    <
                                            CartItem
                                            >
                                    keys
                                    =
                                    carts
                                            .
                                            getAll
                                                    (
                                                            true
                                                    );
=======
                            List<CartItem> keys = carts.getAll(true);
>>>>>>> Stashed changes

                        %>

                        <div class="card-header d-flex justify-content-between align-items-center ">
                            <%
                                if
                                (
                                        user
                                                !=
                                                null
                                ) {
                                    if
                                    (
                                            user
                                                    .
                                                    nearWish
                                                            (
                                                            )
                                                    !=
                                                    null
                                    ) {
                            %>
                            <h5 class="my-2 h5 text-danger d-inline-block">Ngày yêu thích cuối
                                cùng:<%=FormatTime
                                        .
                                        format
                                                (
                                                        user
                                                                .
                                                                nearWish
                                                                        (
                                                                        )
                                                        ,
                                                        false
                                                )%>
                            </h5>
<<<<<<< Updated upstream
                            <%
                                    }
                                }%>
                            <h5 class="my-2 h5 text-danger d-inline-block" id="mount_wish">Số lượng yêu
                                thích: <%=keys
                                        .
                                        size
                                                (
                                                )%>
=======
                            <%}%>
                            <h5 class="my-2 h5 text-danger d-inline-block" id="mount_wish">Số lượng yêu
                                thích: <%=keys.size()%>
>>>>>>> Stashed changes
                            </h5>
                        </div>
                        <div class="card-body">
                            <%
<<<<<<< Updated upstream
                                if
                                (
                                        keys
                                                .
                                                size
                                                        (
                                                        )
                                                !=
                                                0
                                ) {
=======
                                if (keys.size() != 0) {
>>>>>>> Stashed changes
                            %>

                            <table id="dtMaterialDesignExample2" class="table " cellspacing="0" width="100%">
                                <thead>
                                <tr>
                                    <th scope="col">Tên</th>
                                    <th scope="col">Hình ảnh</th>
                                    <th scope="col">Màu sắc</th>
                                    <th scope="col">Giá</th>
                                    <th scope="col">Trạng thái</th>
                                    <th scope="col">Thao tác</th>

                                </tr>
                                </thead>
                                <tbody>
                                <%

                                    for
                                    (
                                            CartItem
                                                    item
                                            :
                                            keys
                                    ) {
<<<<<<< Updated upstream
                                        Phone
                                                phone2
                                                =
                                                item
                                                        .
                                                        _phone
                                                                (
                                                                );
                                        PhoneCap
                                                phoneCap
                                                =
                                                item
                                                        .
                                                        _phoneCap
                                                                (
                                                                );
                                        PhoneColor
                                                phoneColor
                                                =
                                                item
                                                        .
                                                        _phoneColor
                                                                (
                                                                );
=======
                                        Phone phone = item._phone();
                                        PhoneCap phoneCap = item._phoneCap();
                                        PhoneColor phoneColor = item._phoneColor();
>>>>>>> Stashed changes

                                %>

                                <tr>
                                    <td class="align-middle justify-content-center"><%=phoneCap
                                            .
                                            buildName
                                                    (
                                                    )
                                    %>
                                    </td>
                                    <td><img style="width: 70px; height: 70px;"
                                             src="<%=phoneColor.getImg()%>"
                                             alt=""></td>
<<<<<<< Updated upstream
                                    <td class="align-middle justify-content-center"><%=phoneColor
                                            .
                                            _color
                                                    (
                                                    )
                                                    .
                                            getName
                                                    (
                                                    )%>
=======
                                    <td class="align-middle justify-content-center"><%=phoneColor._color().getName()%>
>>>>>>> Stashed changes
                                    </td>
                                    <td class="justify-content-center align-middle"><%=FormatMoney
                                            .
                                            format
                                                    (
                                                            phoneCap
                                                                    .
<<<<<<< Updated upstream
                                                                    getPriceOr
                                                                            (
                                                                            )
=======
                                                                    getPriceOr()
>>>>>>> Stashed changes


                                                    )%>
                                        </br>
                                        <%=FormatMoney
                                                .
                                                format
                                                        (
                                                                phoneCap
                                                                        .
                                                                        getPriceSale
                                                                                (
                                                                                )
                                                        )%>
                                    </td>

                                    <td class="justify-content-center align-middle"><%=phoneCap
                                            .
                                            getStatus
                                                    (
                                                    )  %>
                                    </td>
                                    <td class="justify-content-center align-middle group-selectBTN">
                                        <div class="ILB mr-3" style="display: inline-block; cursor: pointer;">
                                            <a class=" <%=phoneCap.getStatus().equalsIgnoreCase("đã hết hàng")?"hethang":"add-cart"%>"
                                               val="<%=item.getPhoneId()%>"
                                               val2="<%=item.getColorId()%>"
                                               val1="<%=item.getCapId()%>"

                                               class="ILB mr-3"
                                               style="display: inline-block; cursor: pointer;">

                                                <i class="fa-solid fa-cart-plus mr-1"></i>
                                                Thêm
                                            </a>
                                        </div>
                                        <div class="ILB" style="display: inline-block; cursor: pointer;">
                                            <a class="delete-wish" val="<%=item.getPhoneId()%>"
                                               val2="<%=item.getColorId()%>"
                                               val1="<%=item.getCapId()%>"
                                               class="ILB mr-3"
                                               style="display: inline-block; cursor: pointer;">

                                                <i class="fa-regular fa-trash-can mr-1"></i>
                                                Xóa
                                            </a>
                                        </div>
                                        <div class="ILB" style="display: inline-block; cursor: pointer;">
                                            <a href="/phone-detail?id=<%=item.getPhoneId()%>&colorId=<%=item.getColorId()%>&capId=<%=item.getCapId()%>%>"
                                               class="ILB mr-3"
                                               style="display: inline-block; cursor: pointer;">
                                                <i class="fa-solid fa-up-right-from-square mr-1"></i>
                                                tới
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
                            } else {%>
                            <div class=" text-center d-flex justify-content-center align-items-center ">
                                <a href="/phone-filter"
                                   class="btn btn-danger btn-lg px-5 ">Mua sắm</a>
                            </div>
                            <%}%>
                        </div>
                    </div>
                </div>
            </div>


        </section>

    </div>

</main>

<content tag="local_script">
    <script src="/lib/mdb4/js/addons/datatables.min.js"></script>
    <script>
<<<<<<< Updated upstream
        <%if(user!=null){
            int idTinh2 = user.getProvinceID();
            int idHuyen2 = user.getDistrictID();
            String idXa2 = user.getWardCode();
            %>

        function checkPasswordMatch2() {
            const password = $("#password");
            const repassword = $("#repassword");
            const tab = $("#tab");

            if (password.val() !== repassword.val()) {
                repassword[0].setCustomValidity("Mật khẩu nhập lại không chính xác");
                return false;
            } else {
                tab.val(tabId);
                repassword[0].setCustomValidity("");
                return true;
=======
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

        getTinh();


        const provinceId = <%=user.getProvinceID()%>;
        const districId = <%=user.getDistrictID()%>;
        const wardCode = <%=user.getWardCode()%>;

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
                            html += '<option value="' + data[i].ProvinceID + '" ' + (provinceId != null ? (provinceId == data[i].ProvinceID ? "selected" : "") : (i === 0 ? "selected" : "")) + ' >' + data[i].ProvinceName + '</option>';
                        }
                        $('#tinh').html("");
                        $('#tinh').html(html);
                        getHuyen($('#tinh option:selected').val());
                        $('#tinh').materialSelect();
                        // $('.mdb-select').materialSelect();
                    }
                    console.log(responseText);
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
                            html += '<option value="' + data[i].DistrictID + '" ' + (districId != null ? (districId == data[i].DistrictID ? "selected" : "") : (i === 0 ? "selected" : "")) + ' >' + data[i].DistrictName + '</option>';
                        }
                        $('#huyen').html("");
                        $('#huyen').html(html);
                        getXa($('#huyen option:selected').val());
                        // $('.mdb-select').materialSelect();
                        $('#huyen').materialSelect();
                    }
                    console.log(responseText);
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
                            html += '<option value="' + data[i].WardCode + '" ' + (wardCode != null ? (wardCode == data[i].WardCode ? "selected" : "") : (i === 0 ? "selected" : "")) + ' >' + data[i].WardName + '</option>';
                        }
                        $('#xa').html("");
                        $('#xa').html(html);

                        $('#xa').materialSelect();
                    }
                    console.log(responseText);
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

        })

        let table;
        $(document).ready(function () {
            // $('.mdb-select').materialSelect();
            let url = location.href.replace(/\/$/, "");
            if (location.hash) {
                const hash = url.split("#");
                $('#myTabProductList a[href="#' + hash[1] + '"]').tab("show");
                url = location.href.replace(/\/#/, "#");
                history.replaceState(null, null, url);
                setTimeout(() => {
                    $(window).scrollTop(0);
                }, 400);
>>>>>>> Stashed changes
            }
        }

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


        const provinceId2 = <%=provinceId%>;
        const districId2 = <%=districId%>;
        const wardCode2 = <%=wardCode%>;

        const provinceId6 = <%=idTinh2%>;
        const districId6 = <%=idHuyen2%>;
        const wardCode6 = <%=idXa2%>;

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
                            html += '<option value="' + data[i].ProvinceID + '" ' + (provinceId2 !== null ? (provinceId2 === data[i].ProvinceID ? "selected" : "") : (provinceId6 === data[i].ProvinceID ? "selected" : "")) + ' >' + data[i].ProvinceName + '</option>';
                        }
                        $('#tinh').html("");
                        $('#tinh').html(html);
                        getHuyen($('#tinh option:selected').val());
                        $('#tinh').materialSelect();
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

        $('.huy').on('click', function () {
            const data1 = {
                "orderId": $(this).attr('val')
            }
            Swal.fire({
                title: 'Are you sure cancel?',
                text: "You won't be able to revert this!",
                icon: 'warning',
                showCancelButton: true,
                confirmButtonColor: '#3085d6',
                cancelButtonColor: '#d33',
                confirmButtonText: 'Yes, cancel it!'
            }).then((result) => {
                if (result.value === true) {
                    $("div.loading").show();
                    $.ajax({
                        type: 'PUT', url: "/payment",
                        dataType: 'json',
                        contentType: 'application/json;charset=utf-8',
                        data: JSON.stringify(data1),

                    }).done(function (responseText) {
                        alert('Hủy thành công', 'success');
                        window.location.reload();
                    }).fail(function (jqXHR, status, error) {
                        if (jqXHR.status !== 500) {
                            warningAlert(jqXHR.responseText);
                        } else warningAlert("Xảy ra lỗi. <br/>Vui lòng liên hệ Admin để sửa lỗi.");
                    }).always(function () {
                        $("div.loading").hide();
                    });

                }
            })
        });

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
                            html += '<option value="' + data[i].DistrictID + '" ' + (districId2 !== null ? (districId2 === data[i].DistrictID ? "selected" : "") : (districId6 === data[i].DistrictID ? "selected" : "")) + '>' + data[i].DistrictName + '</option>';
                        }
                        $('#huyen').html("");
                        $('#huyen').html(html);
                        getXa($('#huyen option:selected').val());
                        // $('.mdb-select').materialSelect();
                        $('#huyen').materialSelect();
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
                            html += '<option value="' + data[i].WardCode + '" ' + (wardCode2 !== null ? (wardCode2 === data[i].WardCode ? "selected" : "") : (String(wardCode6) === data[i].WardCode ? "selected" : "")) + ' >' + data[i].WardName + '</option>';
                        }
                        $('#xa').html("");
                        $('#xa').html(html);

                        $('#xa').materialSelect();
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

        })
        let tabId = '';
        let table;
        let table2;
        $(document).ready(function () {
            // $('.mdb-select').materialSelect();

            $(' tbody').on('click', 'i.fa-trash-can ', function () {
                let data2 = {
                    id: $(this).attr('val')
                }
                let current = $(this);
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
                        var row = table2.row(current.parents('tr'));
                        $.ajax({
                            type: 'DELETE', url: "/api/history-login",
                            dataType: 'json',
                            contentType: 'application/json',
                            data: JSON.stringify(data2),

                        }).done(function (responseText) {
                            alert('Xóa Thành Công', 'success');
                            row.remove().draw();
                        }).fail(function (jqXHR, status, error) {
                            if (jqXHR.status !== 500) {
                                warningAlert(jqXHR.responseText);
                            } else warningAlert("Xảy ra lỗi. <br/>Vui lòng liên hệ Admin để sửa lỗi.");
                        }).always(function () {
                            $("div.loading").hide();
                        });

                    }
                })
            });
            $('.xem-order').on('click', function (e) {
                const id = $(this).attr('val');
                console.log(id)
                $.ajax({
                    type: 'GET', url: "/OrderDetailController" + "?id=" + id
                }).done(function (responseText) {
                    $('#viewDetail').modal();
                    $('#viewDetail .order-id').text(responseText['order-id']);
                    $('#viewDetail .order-detail-id').text(responseText['order-detail-id']);
                    $('#viewDetail .name').text(responseText.name);
                    $('#viewDetail .color').text(responseText.color);
                    $('#viewDetail .quantity').text(responseText.quantity);
                    $('#viewDetail .priceOr').text(responseText.priceOr);
                    $('#viewDetail .priceSale').text(responseText.priceSale);
                    $('#viewDetail .total').text(responseText.total);
                    $('#viewDetail .weight').text(responseText.weight);
                    $('#viewDetail .fee').text(responseText.fee);
                    $('#viewDetail .time-create').text(responseText['time-create']);
                    $('#viewDetail .time-ship').text(responseText['time-ship']);
                    $('#viewDetail .phone').text(responseText.phone);
                    $('#viewDetail .address').text(responseText.address);
                    $('#viewDetail .address2').text(responseText.address2);
                    $('#viewDetail .discount').text(responseText.discount);
                    $('#viewDetail .totalmount').text(responseText.totalmount);
                    $('#viewDetail .length').text(responseText.length);
                    $('#viewDetail .weight2').text(responseText.weight2);
                    $('#viewDetail .height').text(responseText.height);
                    $('#viewDetail .width').text(responseText.width);
                    $('#viewDetail .status').text(responseText.status);
                    $('#viewDetail .huy').attr('val', responseText['order-id'])
                    $('#viewDetail .img img').attr('src', responseText['img'])
                    if (Boolean(responseText['huy'])) {
                        $('#huy2').html("")
                        $('#huy2').html('<button type="button" class="btn btn-outline-danger text-uppercase" val="' + responseText['order-id'] + '">Hủy vận chuyển</button>');
                    }
                    $('#viewDetail .img img').attr('src', responseText['img'])

                }).fail(function (jqXHR, status, error) {
                    if (jqXHR.status !== 500) {
                        warningAlert('Lỗi liệu lỗi');
                    } else warningAlert("Xảy ra lỗi. <br/>Vui lòng liên hệ Admin.");
                })
            })


            $('#delete-log-all').on('click', function () {
                let current = $(this);
                Swal.fire({
                    title: 'Are you sure delete all?',
                    text: "You won't be able to revert this!",
                    icon: 'warning',
                    showCancelButton: true,
                    confirmButtonColor: '#3085d6',
                    cancelButtonColor: '#d33',
                    confirmButtonText: 'Yes, delete all it!'
                }).then((result) => {
                    if (result.value === true) {
                        $("div.loading").show();
                        $.ajax({
                            type: 'DELETE', url: "/api/history-login",
                            dataType: 'json',
                            contentType: 'application/json',
                            data: JSON.stringify({}),

                        }).done(function (responseText) {
                            alert('Xóa Tất Cả Thành Công', 'success');
                            window.location.reload();
                        }).fail(function (jqXHR, status, error) {
                            if (jqXHR.status !== 500) {
                                warningAlert(jqXHR.responseText);
                            } else warningAlert("Xảy ra lỗi. <br/>Vui lòng liên hệ Admin để sửa lỗi.");
                        })

                    }
                })
            });


<<<<<<< Updated upstream
            $(window).on('load', function () {
                const url = location.href.replace(/\/$/, "");


// Show the modal if the URL ends with "#show2"
                if (url.endsWith("#show2")) {
                    $('#modal_change_pass').modal();
                }

// Load the tab associated with the hash value in the URL
                if (location.hash) {
                    const hash = url.split("#")[1];
                    tabId = "#" + hash;
                    if (hash === 'panel21' || hash === '') getTinh()
                    $('#myTabProductList a[href="#' + hash + '"]').tab("show");
                    const newUrl = location.href.replace(/\/#/, "#");
                    history.replaceState(null, null, newUrl);
                    setTimeout(() => {
                        $(window).scrollTop(0);
                    }, 400);
                } else {
                    getTinh()
                    $('#myTabProductList a[href="#panel21"]').tab("show");
                    const newUrl = location.href.replace(/\/#/, "#");
                    history.replaceState(null, null, newUrl);
                    setTimeout(() => {
                        $(window).scrollTop(0);
                    }, 400);
                }

                <% if (errors2 != null && !errors2.isEmpty()) { %>
// Show the modal if there are errors
                window.history.replaceState("", "", tabId + "#show2");
                $('#modal_change_pass').modal();
                <% } %>

// Update the URL when a tab is clicked
                $('a[data-toggle="tab"]').on("click", function () {
                    tabId = $(this).attr("href");
                    if (tabId === '#panel21') getTinh();
                    const newUrl = url.split("#")[0] + tabId;
                    history.replaceState(null, null, newUrl);
                });

// Update the URL when the modal is shown or hidden
                $('#modal_change_pass').on('show.bs.modal', function () {
                    window.history.replaceState("", "", '/user-profile' + tabId + '#show2');
                });

                $('#modal_change_pass').on('hide.bs.modal', function () {
                    window.history.replaceState("", "", "/user-profile" + tabId);
                });

// Update the URL when the "Change Password" button is clicked
                $("#btn_change_pass").click(function () {
                    const newUrl = "/user-profile" + tabId + "#show2";
                    window.history.replaceState("", "", newUrl);
                    $('#modal_change_pass').modal();
                });

            });


            $('#dtMaterialDesignExample').DataTable();
            table2 = $('#dtMaterialDesignExample3').DataTable();

=======

            $('#dtMaterialDesignExample').DataTable();
            table = $('#dtMaterialDesignExample2').DataTable();
>>>>>>> Stashed changes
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
            <%}%>
            table = $('#dtMaterialDesignExample2').DataTable();
            $('#dtMaterialDesignExample2_wrapper').find('label').each(function () {
                $(this).parent().append($(this).children());
            });
            $('#dtMaterialDesignExample2_wrapper .dataTables_filter').find('input').each(function () {
                const $this = $(this);
                $this.attr("placeholder", "Search");
                $this.removeClass('form-control-sm');
            });
            $('#dtMaterialDesignExample2_wrapper .dataTables_length').addClass('d-flex flex-row');
            $('#dtMaterialDesignExample2_wrapper .dataTables_filter').addClass('md-form');
            $('#dtMaterialDesignExample2_wrapper select').removeClass(
                'custom-select custom-select-sm form-control form-control-sm');
            $('#dtMaterialDesignExample2_wrapper select').addClass('mdb-select');
            $('#dtMaterialDesignExample2_wrapper .mdb-select').materialSelect();
            $('#dtMaterialDesignExample2_wrapper .dataTables_filter').find('label').remove();
            $('#dtMaterialDesignExample2_paginate .pagination').addClass('pg-red');


            $('#dtMaterialDesignExample3_wrapper').find('label').each(function () {
                $(this).parent().append($(this).children());
            });
            $('#dtMaterialDesignExample3_wrapper .dataTables_filter').find('input').each(function () {
                const $this = $(this);
                $this.attr("placeholder", "Search");
                $this.removeClass('form-control-sm');
            });
            $('#dtMaterialDesignExample3_wrapper .dataTables_length').addClass('d-flex flex-row');
            $('#dtMaterialDesignExample3_wrapper .dataTables_filter').addClass('md-form');
            $('#dtMaterialDesignExample3_wrapper select').removeClass(
                'custom-select custom-select-sm form-control form-control-sm');
            $('#dtMaterialDesignExample3_wrapper select').addClass('mdb-select');
            $('#dtMaterialDesignExample3_wrapper .mdb-select').materialSelect();
            $('#dtMaterialDesignExample3_wrapper .dataTables_filter').find('label').remove();
            $('#dtMaterialDesignExample3_paginate .pagination').addClass('pg-red');
        });

    </script>
    <%@include file="/common/web/apicart.jsp" %>
</content>


</body>

</html>

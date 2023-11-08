<%@ page import="vn.edu.hcmuaf.fit.api.users.User" %>
<%@ page import="vn.edu.hcmuaf.fit.until.CookieUntil" %>
<%@ page import="vn.edu.hcmuaf.fit.until.SessionUntil" %>
<%@ page import="vn.edu.hcmuaf.fit.api.brands.Brand" %>
<%@ page import="vn.edu.hcmuaf.fit.api.models.Model" %>
<%@ page import="vn.edu.hcmuaf.fit.api.brands.BrandDAO" %>
<%@ page import="vn.edu.hcmuaf.fit.until.TranportUntil" %>
<%@ page import="java.net.URISyntaxException" %>
<%@ page import="vn.edu.hcmuaf.fit.api.agency.Agency" %>
<%@ page import="vn.edu.hcmuaf.fit.api.agency.AgencyDAO" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<header id="header">
    <%

        String username = CookieUntil.get("username", request);
        String password = CookieUntil.get("password", request);
        String username2 = (String) SessionUntil.get(request, "username");
        String remem = (String) SessionUntil.get(request, "remem");
        User user = (User) SessionUntil.get(request, "USER");

        String n = CookieUntil.get("failedAttempts", request);
        if (n == null) n = "0";

    %>

    <div class="modal fade" id="modal_show" tabindex="-1" role="dialog" aria-labelledby="myModalLabel"
         aria-hidden="true">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <%
                    int nn = Integer.parseInt(n);
                    if (nn >= 5) {
                %>
                <div class="alert alert-danger alert-dismissible fade show" role="alert">
                    Bạn đã đăng nhập sai quá 5 lần. hãy trở lại sau <strong>15 phút.</strong>
                    <button type="button" class="close" data-dismiss="alert" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                </div>
                <%
                } else {
                %>
                <form action="/login" method="post">

                    <div class="modal-header text-center">
                        <h4 class="modal-title w-100 font-weight-bold text-uppercase">đăng nhập tài khoản</h4>
                        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                            <span aria-hidden="true">&times;</span>
                        </button>
                    </div>
                    <% if (errors != null && !errors.isEmpty()) { %>
                    <div class="alert alert-warning alert-dismissible fade show" role="alert">
                        <% for (String error : errors) { %> <strong><%= error %>
                    </strong> <br> <% } %>
                        <button type="button" class="close" data-dismiss="alert" aria-label="Close">
                            <span aria-hidden="true">&times;</span>
                        </button>
                    </div>
                    <%

                        }
                        SessionUntil.delItem(request, "errors");
                    %>
                    <div class="modal-body mx-3">
                        <div class="md-form mb-3">
                            <i class="fas fa-envelope prefix grey-text text-danger"></i>
                            <input type="email" name="fEmail"
                                   value="<%=(username!=null)?username:((username2!=null)?username2:"")%>"
                                   id="defaultForm-email" class="form-control validate" required>
                            <label data-error="wrong" data-success="right" for="defaultForm-email"> Email</label>
                        </div>
                        <input type="hidden" name="path" value="<%=currentUrl%>">
                        <div class="md-form mb-4">
                            <i class="fas fa-lock prefix grey-text text-danger"></i>
                            <input type="password" name="fPass" id="defaultForm-pass"
                                   pattern="^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$"
                                   title="Password must be at least 8 characters long and contain at least one uppercase letter, one lowercase letter, one number, and one special character (@$!%*?&)"
                                   class="form-control validate"
                                   value="<%=password!=null ?password:""%>"
                                   required>
                            <label data-error="wrong" data-success="right" for="defaultForm-pass">Mật khẩu</label>

                        </div>

                        <div class="d-flex justify-content-between">
                            <a href="https://accounts.google.com/o/oauth2/auth?scope=profile+email&redirect_uri=http://localhost:8088/login-google&response_type=code
		                            &client_id=381145232155-tava3m5g6i6haltcg301fbncpg1b44ks.apps.googleusercontent.com&approval_prompt=force">Đăng
                                nhập bằng Google</a>
                            <a href="https://www.facebook.com/dialog/oauth?client_id=232200559559049&redirect_uri=http://localhost:8088/login-facebook&scope=public_profile+email">Đăng
                                nhập bằng Facebook</a>
                        </div>
                        <div class="d-flex justify-content-between">
                            <!-- Material checked -->
                            <div class="form-check p-0">
                                <input type="checkbox" name="remember" class="form-check-input"
                                       id="remember"
                                    <%=remem!=null?remem: (username!=null&&password!=null)?"checked":""%>>
                                <label class="form-check-label" for="remember">Nhớ mật khẩu</label>
                            </div>
                            <a href="/reset-pass" class="text-danger">Quên mật khẩu</a>
                        </div>
                        <!-- Material checked -->
                    </div>
                    <div class="modal-footer d-flex justify-content-between">
                        <span>Bạn chưa có tài khoản? <a href="/register" class="text-danger">Đăng ký</a></span>
                        <button type="submit" class="btn btn-danger ">Đăng nhập</button>
                    </div>
                </form>
                <%}%>
            </div>
        </div>
    </div>
    <div class="modal fade show" id="modal_city" tabindex="-1" role="dialog"
         aria-labelledby="myModalLabel" aria-modal="true"
         style="padding-right: 17px; display: none;">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <div class="modal-header text-center pt-1 pb-1">
                    <h4 class="modal-title w-100 font-weight-bold text-uppercase">chọn tỉnh / thành phố</h4>
                    <button type="button" class="close" data-dismiss="modal"
                            aria-label="Close">
                        <span aria-hidden="true">×</span>
                    </button>
                </div>
                <div class="modal-body mx-3 ">
                    <form id="form_city">
                        <div class="md-form">
                            <select class="mdb-select "
                                    id="tinh2" data-value="number" name="location_tinh">
                            </select>
                        </div>
                        <div class="md-form">
                            <select class="mdb-select "
                                    id="huyen2" data-value="number" name="location_huyen">
                            </select>

                        </div>
                        <div class="md-form">
                            <select class="mdb-select "
                                    id="xa2" name="location_xa">
                            </select>
                        </div>

                    </form>
                </div>

                <div class="modal-footer d-flex justify-content-center pt-1 pb-1">
                    <button class="btn btn-danger" onclick="$('form#form_city').submit()">Gửi</button>
                </div>
            </div>
        </div>
    </div>


    <div class="d-head ">
        <div class="head-top bg-danger" style="z-index: 99; position: relative ">
            <div class="container">
                <div class="row align-items-center w-100 mx-auto ">
                    <div class="col-1 d-block d-sm-none d-flex align-items-center text-white"><i class="fa fa-bars"></i>
                    </div>
                    <!--end col-9-->
                    <div class="col-xl-2 col-lg-2 col-md-2 col-4 p-0 ">
                        <a href="${pageContext.request.contextPath}/home" title=""><img
                                src="/assets/images/fptshop-logo.png"
                                class="img-fluid"></a>
                    </div>
                    <div class="col-7 pull-right d-flex justify-content-end align-items-center d-sm-none text-white"><i
                            class="fa fa-shopping-cart"></i></div>
                    <div class=" " style="max-width: 11.666667% !important;flex:0 0 11.666667% !important;">
                        <a class="nav-link text-center text-white  " id="btn_city">
                            <div>
                                <i class="fa-solid fa-location-dot fa-lg mr-2 fa-bounce "></i>
                            </div>
                            xem giá
                            tại
                            <div id="name_tinh">
                                <%=TranportUntil.getNameTinhCurrent(CookieUntil.get("tinh", request))%>
                            </div>
                        </a>
                    </div>
                    <%String search = (String) request.getAttribute("search");%>
                    <div class=" p-0 " style="max-width: 30% !important;flex: 0 0 30% !important;">
                        <div class="input-group ">
                            <form action="/phone-filter" id="search" style="width: 80%">
                                <input type="text" class="form-control " id="search_ajax"
                                       value="<%=(search!=null)?search:"" %>"
                                       placeholder="Tìm kiếm sản phẩm" autocomplete="off"
                                       aria-label="Recipient's username" aria-describedby="basic-addon2" name="search">
                            </form>
                            <div class="input-group-append ">
                                <a class="input-group-text bg-dark text-white  border-0 " id="basic-addon2"
                                   onclick="document.getElementById('search').submit()"><i
                                        class="fa fa-search"></i></a>
                            </div>
                            <style>
                                /*th {*/
                                /*    padding: 0 !important;*/
                                /*}*/

                                td, th {
                                    padding-top: 8px !important;
                                    padding-bottom: 8px !important;
                                    /*padding-left: 0 !important;*/
                                }

                            </style>
                            <div id="search_box" class="pl-2 pb-2 " style=" visibility: hidden;
    width: 160%;position: absolute;top: 100%;left: 0;
    overflow: hidden;
    border-radius: 1%;
    border: none;
    display: flex;
    background: whitesmoke;
">
                                <div style=" width: 80%;
    border-radius: 5%;
">
                                    <table class="table m-0" id="table_noresult">
                                        <tbody id="noresult">
                                        </tbody>
                                    </table>
                                    <table class="table " id="table_nospace">
                                        <thead class="grey lighten-2 black-text">
                                        <tr>
                                            <th colspan="2" class="">từ khóa phổ biến</th>
                                        </tr>
                                        </thead>
                                        <tbody id="nospace">

                                        </tbody>
                                    </table>

                                    <table id="str" class="table m-0">
                                        <tbody>


                                        </tbody>
                                    </table>


                                    <table class="table " id="table_hang">
                                        <thead class="grey lighten-2 black-text">
                                        <tr>
                                            <th colspan="2" style="width: 500px;" class="">Hãng</th>
                                        </tr>
                                        </thead>
                                        <tbody id="brands">

                                        </tbody>
                                    </table>


                                    <table class="table w-100" id="table_dong">
                                        <thead class="grey lighten-2  black-text">
                                        <tr>
                                            <th colspan="2" style="width: 500px;" class="">Dòng</th>
                                        </tr>
                                        </thead>
                                        <tbody id="models">

                                        </tbody>
                                    </table>


                                </div>
                                <div style=" width: 80%;
    border-radius: 5%;
">
                                    <table class="table" id="table_result">
                                        <tbody id="search_result">

                                        </tbody>
                                    </table>
                                </div>
                            </div>
                        </div>
                    </div>
                    <!--end col-6-->
                    <div class="col-xl-5 col-lg-5 col-md-5 col-12 d-none d-sm-block p-0 head ">
                        <ul class="nav justify-content-end">
                            <li class="nav-item ">
                                <a id="lsdh" class="nav-link text-center text-white ">
                                    <div>
                                        <i class="fa-solid fa-clock-rotate-left fa-lg fa-spin fa-spin-reverse "
                                           style="line-height: 1;"></i>
                                    </div>

                                    lịch sử mua hàng
                                </a>
                            </li>


                            <li class=" nav-item dropdown  ">
                                <a class="nav-link text-center text-white " href="/carts">
                                    <div><i class="  fa fa-shopping-cart fa-lg" style="line-height: 1;"
                                            aria-hidden="true"></i></div>
                                    Giỏ hàng</a>
                                <div id="cart">
                                </div>
                                <%--                                        <%}%>--%>
                            </li>

                            <li class="nav-item">
                                <a class="nav-link text-center text-white " href="/user-profile#panel23">
                                    <div>
                                        <i class="fa fa-heart fa-lg" style="line-height: 1;" aria-hidden="true"></i>
                                        <div id="wish" class="d-inline-block">

                                        </div>
                                    </div>
                                    Sản phẩm đã thích</a>
                            </li>
                            <li class="nav-item">
                                <%
                                    //                                    User user = (User) SessionUntil.get(request, Variable.Global.USER.toString());
                                    if (user == null) {
                                %>
                                <a class="nav-link text-center text-white" id="btn-login"

                                >
                                    <div><i class="fa fa-user fa-lg fa-flip" aria-hidden="true"
                                            style="line-height: 1;"></i>
                                    </div>
                                    Đăng nhập
                                </a>
                                <%} else {%>
                                <a class="nav-link text-center text-white"
                                   href=" /user-profile#panel21 ">
                                    <div><i class="fa fa-user fa-lg fa-flip" aria-hidden="true"
                                            style="line-height: 1;"></i>
                                    </div>
                                    Tài Khản
                                </a>
                                <%}%>

                            </li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>

        <!--end head-top-->
        <div class="head-menu bg-dark nav-scroller">
            <div class="container">
                <ul class="nav row row-sm">
                    <%
                        List<Brand> brandList = new BrandDAO().list("", Brand.class, null, 10, null, null);
                        for (Brand brand : brandList
                        ) {
                    %>
                    <li class="nav-item ol-md-4 dropdown hvr-grow_color dropdown-toggle" aria-haspopup="true"
                        aria-expanded="false">
                        <a href="/phone-filter?brandCheck=<%=brand.getId()%>"
                           class="nav-link text-white text-uppercase">
                            <i class="fa-solid fa-mobile-screen mr-2" class="dropdown-toggle" role="button">

                            </i><%=brand.getName()%>
                        </a>
                        <%
                            if (!brand._models().isEmpty()) {
                                List<Model> models = brand._models();
                        %>
                        <div class="dropdown-menu">
                            <%
                                for (Model model : models
                                ) {

                            %>
                            <a class="dropdown-item p-1"
                               href="phone-filter?modelCheck=<%=model.getId()%>&brandCheck=<%=brand.getId()%>"><%=model.getName()%>
                            </a>
                            <div class="dropdown-divider"></div>
                            <%}%>
                            <a class="dropdown-item p-1 " href="/phone-filter?brandCheck=<%=brand.getId()%>">Xem tất
                                cả</a>
                        </div>
                        <%}%>
                    </li>
                    <%}%>
                </ul>
            </div>
        </div>
        <!--end head-menu-->
    </div>
    <!--end d-head-->

    <div class="m-head d-block d-sm-none"></div>
</header>



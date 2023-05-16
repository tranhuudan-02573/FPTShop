<%@ page import="vn.edu.hcmuaf.fit.controller.api.users.User" %>
<%@ page import="vn.edu.hcmuaf.fit.until.SessionUntil" %>
<%@ page import="vn.edu.hcmuaf.fit.constant.Variable" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%User user = (User) SessionUntil.get(request, Variable.Global.ADMIN.toString()); %>
<div class="modal fade" id="modal" tabindex="-1" role="dialog" aria-labelledby="myModalLabel"
     aria-hidden="true">

    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <form action="/change-pass" method="post" id="form2">
                <input hidden name="action" value="update-pass">
                <div class="modal-header text-center">
                    <h4 class="modal-title w-100 font-weight-bold text-uppercase ">Đổi mật khẩu tài khoản</h4>
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                </div>
                <div class="modal-body mx-3">
                    <div class="md-form mb-5">
                        <i class="fas fa-envelope prefix grey-text text-danger"></i>
                        <input type="password" id="pass-old" name="pass-old" class="form-control validate">
                        <label data-error="wrong" data-success="right" for="pass-old">Mật khẩu cũ</label>
                    </div>
                    <div class="md-form mb-5">
                        <i class="fas fa-lock prefix grey-text text-danger"></i>
                        <input type="password" id="pass-new" name="pass-new" class="form-control validate">
                        <label data-error="wrong" data-success="right" for="pass-new">Mật khẩu mới</label>
                    </div>

                    <div class="md-form mb-4">
                        <i class="fas fa-repeat prefix grey-text text-danger"></i>
                        <input type="password" id="repass-new" name="repass-new" class="form-control validate">
                        <label data-error="wrong" data-success="right" for="repass-new">Nhập lại mật khẩu</label>

                    </div>
                    <div class="d-flex justify-content-between">
                        <!-- Material checked -->
                        <!-- Material checked -->
                        <div class="form-check p-0">
                            <input type="checkbox" class="form-check-input" name="log" id="log" checked>
                            <label class="form-check-label" for="log">Dùy trì đăng nhập</label>
                        </div>
                        <a href="/reset-pass" class="text-danger">Quên mật khẩu</a>
                    </div>
                </div>
                <div class="modal-footer d-flex justify-content-between">
                    <span> Đăng nhập tài khoản khác? <a href="/logout" class="text-danger">Thoát</a></span>
                    <button type="submit" onclick="document.getElementById('form2').submit()"
                            class="btn btn-danger waves-effect ">Thay đổi
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>
<header>
    <!-- Sidebar navigation -->
    <div id="slide-out" class="side-nav fixed wide sn-bg-1">
        <ul class="custom-scrollbar">
            <!-- Logo -->
            <li>
                <div class="logo-wrapper sn-ad-avatar-wrapper">
                    <a href="#"><img
                            src="<%=user.getAvatar()!=null?user.getAvatar():"/assests/images/user/avatar1.png"%>"
                            class="rounded-circle" alt="avatar"><span><%=user.getName()%></span></a>
                </div>
            </li>
            <!--/. Logo -->
            <!-- Side navigation links -->
            <li>
                <ul class="collapsible collapsible-accordion">
                    <li><a href="/admin/home" class="waves-effect"><i class="sv-slim-icon fa-brands fa-flipboard"></i>DashBoard</a>
                    </li>
                    <%if (user.get(Variable.Global.USER.toString()) != null) {%>
                    <li>
                        <a class="collapsible-header waves-effect arrow-r"><i
                                class="sv-slim-icon fa-solid fa-users"></i> Người
                            dùng<i class="fas fa-angle-down rotate-icon"></i></a>
                        <div class="collapsible-body">
                            <ul>
                                <li>
                                    <a href="/admin/manage/user" class="waves-effect">
                                        <span class="sv-slim"> DSND </span>
                                        <span class="sv-normal">Danh sách người dùng</span>
                                    </a>
                                </li>
                                <li><a href="/admin/manage/action" class="waves-effect">
                                    <span class="sv-slim"> DSQ </span>
                                    <span class="sv-normal">Danh sách quyền</span></a>
                                </li>
                            </ul>
                        </div>
                    </li>
                    <%}%>
                    <%if (user.get(Variable.Global.PHONE.toString()) != null) {%>
                    <li>
                        <a class="collapsible-header waves-effect arrow-r"><i
                                class="sv-slim-icon fa-solid fa-phone"></i>Điện
                            thoại<i class="fas fa-angle-down rotate-icon"></i></a>
                        <div class="collapsible-body">
                            <ul>
                                <li>
                                    <a href="/admin/manage/phone" class="waves-effect">
                                        <span class="sv-slim"> DSDT </span>
                                        <span class="sv-normal"> Danh sách điện thoại</span>
                                    </a>
                                </li>
                            </ul>
                        </div>
                    </li>

                    <%}%>
                    <li>
                        <a class="collapsible-header waves-effect arrow-r"><i
                                class="sv-slim-icon fa-solid fa-comment"></i>Review<i
                                class="fas fa-angle-down rotate-icon"></i></a>
                        <div class="collapsible-body">
                            <ul>
                                <li>
                                    <a href="/admin/manage/review" class="waves-effect">
                                        <span class="sv-slim"> DSRV </span>
                                        <span class="sv-normal">Danh sách Review</span>
                                    </a>
                                </li>
                            </ul>
                        </div>
                    </li>


                    <%if (user.get(Variable.Global.DIFFERENCE.toString()) != null) {%>
                    <li>
                        <a class="collapsible-header waves-effect arrow-r"><i
                                class="sv-slim-icon fa-brands fa-squarespace"></i>Difference<i
                                class="fas fa-angle-down rotate-icon"></i></a>
                        <div class="collapsible-body">
                            <ul>
                                <li>
                                    <a href="/admin/manage/color" class="waves-effect">
                                        <span class="sv-slim"> CL </span>
                                        <span class="sv-normal">Color</span>
                                    </a>
                                </li>
                                <li>
                                    <a href="/admin/manage/spec" class="waves-effect">
                                        <span class="sv-slim"> SP </span>
                                        <span class="sv-normal">Spec</span>
                                    </a>
                                </li>
                                <li>
                                    <a href="/admin/manage/cap" class="waves-effect">
                                        <span class="sv-slim"> C </span>
                                        <span class="sv-normal">Cap</span>
                                    </a>
                                </li>
                                <li>
                                    <a href="/admin/manage/sale" class="waves-effect">
                                        <span class="sv-slim"> S </span>
                                        <span class="sv-normal">Sale</span>
                                    </a>
                                </li>
                                <li>
                                    <a href="/admin/manage/model" class="waves-effect">
                                        <span class="sv-slim"> M </span>
                                        <span class="sv-normal">Model</span>
                                    </a>
                                </li>
                                <li>
                                    <a href="/admin/manage/brand" class="waves-effect">
                                        <span class="sv-slim"> B</span>
                                        <span class="sv-normal">Brand</span>
                                    </a>
                                </li>
                            </ul>
                        </div>
                    </li>

                    <%}%>
                    <%if (user.get(Variable.Global.ORDER.toString()) != null) {%>
                    <li>
                        <a class="collapsible-header waves-effect arrow-r"><i
                                class="sv-slim-icon fa-solid fa-cart-shopping"></i>Đơn
                            hàng<i class="fas fa-angle-down rotate-icon"></i></a>
                        <div class="collapsible-body">
                            <ul>
                                <li>
                                    <a href="/admin/manage/order" class="waves-effect">
                                        <span class="sv-slim"> DSDH </span>
                                        <span class="sv-normal">Danh sách đơn hàng</span>
                                    </a>
                                </li>
                            </ul>
                        </div>
                    </li>

                    <%}%>
                    <li><a id="toggle" class="waves-effect"><i class="sv-slim-icon fas fa-angle-double-left"></i>Minimize
                        menu</a>
                    </li>
                </ul>
            </li>
            <!--/. Side navigation links -->
        </ul>
        <div class="sidenav-bg rgba-blue-strong"></div>
    </div>
    <!--/. Sidebar navigation -->
    <!-- Navbar -->
    <nav class="navbar fixed-top navbar-toggleable-md navbar-expand-lg scrolling-navbar double-nav">
        <!-- SideNav slide-out button -->
        <div class="float-left">
            <a href="#" data-activates="slide-out" class="button-collapse"><i class="fas fa-bars"></i></a>
        </div>
        <!-- Breadcrumb-->
        <div class="breadcrumb-dn mr-auto">
            <a href="/">Trang bán hàng</a>
        </div>
        <ul class="nav navbar-nav nav-flex-icons ml-auto">
            <li class="nav-item">
                <a class="nav-link" href="/admin/store"></i></i><span
                        class="clearfix d-none d-sm-inline-block">Khôi phục</span></a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="/admin/home"></i><span
                        class="clearfix d-none d-sm-inline-block">Trang quản lý</span></a>
            </li>
            <li class="nav-item dropdown">
                <a class="nav-link dropdown-toggle" href="#" id="navbarDropdownMenuLink" data-toggle="dropdown"
                   aria-haspopup="true" aria-expanded="false">
                    Cá nhân
                </a>
                <div class="dropdown-menu dropdown-menu-right" aria-labelledby="navbarDropdownMenuLink">
                    <a class="dropdown-item " href="/admin/info">Thông tin</a>
                    <a class="dropdown-item" data-target="#modal" data-toggle="modal">Đổi mật khẩu</a>
                    <a class="dropdown-item" href="/forgot-pass/admin">Quên mật khẩu</a>
                    <div class="dropdown-divider"></div>
                    <a class="dropdown-item" href="#">Thoát</a>
                </div>
            </li>

        </ul>
    </nav>
    <!-- /.Navbar -->
</header>
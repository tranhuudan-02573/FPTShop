<%@ page import="vn.edu.hcmuaf.fit.controller.api.users.User" %>
<%@ page import="vn.edu.hcmuaf.fit.until.SessionUntil" %>
<%@ page import="vn.edu.hcmuaf.fit.constant.Variable" %>
<%@ page import="java.util.List" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    User user = (User) SessionUntil.get(request, Variable.Global.ADMIN.toString());
    List<String> errors2 = (List<String>) SessionUntil.get(request, "errors2");

    String pass = (String) SessionUntil.get(request, "password");
    String log = (String) SessionUntil.get(request, "log");
%>
<header>
    <!-- Sidebar navigation -->
    <div id="slide-out" class="side-nav fixed wide sn-bg-1">
        <ul class="custom-scrollbar">
            <!-- Logo -->
            <li>
                <div class="logo-wrapper sn-ad-avatar-wrapper">
                    <a href="/admin/info"><img
                            id="logo-head"
                            src="<%=user.getAvatar()!=null?user.getAvatar():"/assests/images/user/avatar1.png"%>"
                            class="img-fluid" width="70px" height="70px"
                            alt="avatar"><span><%=user.getName()%></span></a>
                </div>
            </li>
            <!--/. Logo -->
            <!-- Side navigation links -->
            <li>
                <ul class="collapsible collapsible-accordion">
                    <li><a href="/admin/home" class="waves-effect"><i class="sv-slim-icon fa-brands fa-flipboard"></i>DashBoard</a>
                    </li>
                    <%if (user.get("PEOPLE") != null) {%>
                    <li>
                        <a class="collapsible-header waves-effect arrow-r"><i
                                class="sv-slim-icon fa-solid fa-users"></i> Người
                            dùng<i class="fas fa-angle-down rotate-icon"></i></a>
                        <div class="collapsible-body">
                            <ul>
                                <li>
                                    <a href="${pageContext.request.contextPath}/admin/manage/people/user"
                                       class="waves-effect">
                                        <span class="sv-slim"> DSND </span>
                                        <span class="sv-normal">Danh sách người dùng</span>
                                    </a>
                                </li>
                                <li><a href="${pageContext.request.contextPath}/admin/manage/action"
                                       class="waves-effect">
                                    <span class="sv-slim"> DSQ </span>
                                    <span class="sv-normal">Danh sách quyền</span></a>
                                </li>
                                <li><a href="${pageContext.request.contextPath}/admin/manage/people/reviewer"
                                       class="waves-effect">
                                    <span class="sv-slim"> DSQ </span>
                                    <span class="sv-normal">Danh sách reviewer</span></a>
                                </li>
                                <li><a href="${pageContext.request.contextPath}/admin/manage/people/customer"
                                       class="waves-effect">
                                    <span class="sv-slim"> DSQ </span>
                                    <span class="sv-normal">Danh sách customer</span></a>
                                </li>
                                <li><a href="${pageContext.request.contextPath}/admin/manage/people/admin"
                                       class="waves-effect">
                                    <span class="sv-slim"> DSQ </span>
                                    <span class="sv-normal">Danh sách admin</span></a>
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
                                    <a href="${pageContext.request.contextPath}/admin/manage/phone"
                                       class="waves-effect">
                                        <span class="sv-slim"> DSDT </span>
                                        <span class="sv-normal"> Danh sách điện thoại</span>
                                    </a>
                                </li>
                                <li>
                                    <a href="${pageContext.request.contextPath}/admin/manage/phone/color"
                                       class="waves-effect">
                                        <span class="sv-slim"> CL </span>
                                        <span class="sv-normal">Color</span>
                                    </a>
                                </li>
                                <li>
                                    <a href="${pageContext.request.contextPath}/admin/manage/phone/spec"
                                       class="waves-effect">
                                        <span class="sv-slim"> SP </span>
                                        <span class="sv-normal">Spec</span>
                                    </a>
                                </li>
                                <li>
                                    <a href="${pageContext.request.contextPath}/admin/manage/phone/spectype"
                                       class="waves-effect">
                                        <span class="sv-slim"> SPT </span>
                                        <span class="sv-normal">Spec Type</span>
                                    </a>
                                </li>
                                <li>
                                    <a href="${pageContext.request.contextPath}/admin/manage/phone/cap"
                                       class="waves-effect">
                                        <span class="sv-slim"> C </span>
                                        <span class="sv-normal">Cap</span>
                                    </a>
                                </li>
                                <li>
                                    <a href="${pageContext.request.contextPath}/admin/manage/phone/sale"
                                       class="waves-effect">
                                        <span class="sv-slim"> S </span>
                                        <span class="sv-normal">Sale</span>
                                    </a>
                                </li>
                                <li>
                                    <a href="${pageContext.request.contextPath}/admin/manage/phone/model"
                                       class="waves-effect">
                                        <span class="sv-slim"> M </span>
                                        <span class="sv-normal">Model</span>
                                    </a>
                                </li>
                                <li>
                                    <a href="${pageContext.request.contextPath}/admin/manage/phone/brand"
                                       class="waves-effect">
                                        <span class="sv-slim"> B</span>
                                        <span class="sv-normal">Brand</span>
                                    </a>
                                </li>
                                <li>
                                    <a href="${pageContext.request.contextPath}/admin/manage/phone/endow"
                                       class="waves-effect">
                                        <span class="sv-slim">E</span>
                                        <span class="sv-normal">Endow</span>
                                    </a>
                                </li>
                                <li>
                                    <a href="${pageContext.request.contextPath}/admin/manage/phone/promot"
                                       class="waves-effect">
                                        <span class="sv-slim">P</span>
                                        <span class="sv-normal">Promot</span>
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
                                    <a href="${pageContext.request.contextPath}/admin/manage/review"
                                       class="waves-effect">
                                        <span class="sv-slim"> DSRV </span>
                                        <span class="sv-normal">Danh sách Review</span>
                                    </a>
                                </li>
                            </ul>
                        </div>
                    </li>
                    <li>
                        <a class="collapsible-header waves-effect arrow-r"><i
                                class=" sv-slim-icon fa-solid fa-code-branch"></i>Chi nhánh<i
                                class="fas fa-angle-down rotate-icon"></i></a>
                        <div class="collapsible-body">
                            <ul>
                                <li>
                                    <a href="${pageContext.request.contextPath}/admin/manage/agency"
                                       class="waves-effect">
                                        <span class="sv-slim"> DSRV </span>
                                        <span class="sv-normal">Danh sách Chi nhánh</span>
                                    </a>
                                </li>
                                <li>
                                    <a href="${pageContext.request.contextPath}/admin/manage/vendor"
                                       class="waves-effect">
                                        <span class="sv-slim"> DSNCC </span>
                                        <span class="sv-normal">Danh sách nhà cung cấp</span>
                                    </a>
                                </li>
                                <li>
                                    <a href="${pageContext.request.contextPath}/admin/manage/agency/import"
                                       class="waves-effect">
                                        <span class="sv-slim"> DSRV </span>
                                        <span class="sv-normal">Danh sách nhập</span>
                                    </a>
                                </li>
                                <li>
                                    <a href="${pageContext.request.contextPath}/admin/manage/agency/export"
                                       class="waves-effect">
                                        <span class="sv-slim"> DSRV </span>
                                        <span class="sv-normal">Danh sách xuất</span>
                                    </a>
                                </li>
                            </ul>
                        </div>
                    </li>


                    <%if (user.get(Variable.Global.ORDER.toString()) != null) {%>
                    <li>
                        <a class="collapsible-header waves-effect arrow-r"><i
                                class="sv-slim-icon fa-solid fa-cart-shopping"></i>Đơn
                            hàng<i class="fas fa-angle-down rotate-icon"></i></a>
                        <div class="collapsible-body">
                            <ul>
                                <li>
                                    <a href="${pageContext.request.contextPath}/admin/manage/order"
                                       class="waves-effect">
                                        <span class="sv-slim"> DSDH </span>
                                        <span class="sv-normal">Danh sách đơn hàng</span>
                                    </a>
                                </li>
                                <li>
                                    <a href="${pageContext.request.contextPath}/admin/manage/order-detail/accept"
                                       class="waves-effect">
                                        <span class="sv-slim"> DSDH </span>
                                        <span class="sv-normal">Danh sách đơn hàng đã xác nhận</span>
                                    </a>
                                </li>
                                <li>
                                    <a href="${pageContext.request.contextPath}/admin/manage/order-detail/transport"
                                       class="waves-effect">
                                        <span class="sv-slim"> DSDH </span>
                                        <span class="sv-normal">Danh sách đơn hàng đã vận chuyển</span>
                                    </a>
                                </li>
                                <li>
                                    <a href="${pageContext.request.contextPath}/admin/manage/order/transport"
                                       class="waves-effect">
                                        <span class="sv-slim"> DSDH </span>
                                        <span class="sv-normal">Danh sách vận chuyển</span>
                                    </a>
                                </li>
                            </ul>
                        </div>
                    </li>

                    <%}%>
                    <%if (user.get("SYSTEM") != null) {%>
                    <li>
                        <a class="collapsible-header waves-effect arrow-r"><i
                                class=" sv-slim-icon fa-brands fa-ubuntu"></i>Hệ thống<i
                                class="fas fa-angle-down rotate-icon"></i></a>
                        <div class="collapsible-body">
                            <ul>
                                <li>
                                    <a href="${pageContext.request.contextPath}/admin/system/store/phone-store"
                                       class="waves-effect">
                                        <span class="sv-slim"> DSKP </span>
                                        <span class="sv-normal">Khôi phục điện thoại</span>
                                    </a>
                                </li>
                                <li>
                                    <a href="${pageContext.request.contextPath}/admin/system/store/user-store"
                                       class="waves-effect">
                                        <span class="sv-slim"> DSKU </span>
                                        <span class="sv-normal">Khôi phục user</span>
                                    </a>
                                </li>

                                <li>
                                    <a href="${pageContext.request.contextPath}/admin/system/log" class="waves-effect">
                                        <span class="sv-slim"> L </span>
                                        <span class="sv-normal">Log</span>
                                    </a>
                                </li>
                                <li>
                                    <a href="${pageContext.request.contextPath}/admin/system/login-fail"
                                       class="waves-effect">
                                        <span class="sv-slim"> L </span>
                                        <span class="sv-normal">Login fail</span>
                                    </a>
                                </li>
                                <li>
                                    <a href="${pageContext.request.contextPath}/admin/system/login-out-system"
                                       class="waves-effect">
                                        <span class="sv-slim"> L </span>
                                        <span class="sv-normal">Login out system</span>
                                    </a>
                                </li>
                                <li>
                                    <a href="${pageContext.request.contextPath}/admin/system/token"
                                       class="waves-effect">
                                        <span class="sv-slim"> T </span>
                                        <span class="sv-normal">Token</span>
                                    </a>
                                </li>
                                <li>
                                    <a href="${pageContext.request.contextPath}/admin/system/history/user"
                                       class="waves-effect">
                                        <span class="sv-slim"> LSDNU </span>
                                        <span class="sv-normal">Lịch sử đăng nhập người dùng</span>
                                    </a>
                                </li>
                                <li>
                                    <a href="${pageContext.request.contextPath}/admin/system/history/admin"
                                       class="waves-effect">
                                        <span class="sv-slim"> LSDNA </span>
                                        <span class="sv-normal">Lịch sử đăng nhập admin</span>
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
            <%@include file="/common/admin/breadcrumb.jsp" %>
        </div>
        <ul class="nav navbar-nav nav-flex-icons ml-auto">

            <li class="nav-item dropdown">
                <a class="nav-link dropdown-toggle" href="#" id="navbarDropdownMenuLink" data-toggle="dropdown"
                   aria-haspopup="true" aria-expanded="false">
                    Cá nhân
                </a>
                <div class="dropdown-menu dropdown-menu-right" aria-labelledby="navbarDropdownMenuLink">
                    <a class="dropdown-item " href="/admin/info">Thông tin</a>
                    <a class="dropdown-item" href="/admin/info/change-pass">Đổi mật khẩu</a>
                    <a class="dropdown-item" href="/forgot-pass/admin">Quên mật khẩu</a>
                    <div class="dropdown-divider"></div>
                    <a class="dropdown-item " href="/admin/info/transport/all">Danh sách tài khoản vận chuyển</a>
                    <a class="dropdown-item " href="/admin/info/transport">Thông tin tài khoản vận chuyển</a>
                    <a class="dropdown-item" href="/admin/info/transport/change-pass">Đổi mật khẩu tài khoản vận
                        chuyển</a>
                    <div class="dropdown-divider"></div>
                    <a class="dropdown-item" href="/">Trang bán hàng</a>
                    <a class="dropdown-item" href="/admin/home">Trang quản lý</a>
                    <div class="dropdown-divider"></div>
                    <a class="dropdown-item" href="/logout/admin">Thoát</a>
                </div>
            </li>

        </ul>
    </nav>
    <!-- /.Navbar -->
</header>
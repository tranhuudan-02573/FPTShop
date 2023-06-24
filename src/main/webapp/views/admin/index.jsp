<%@ page import="vn.edu.hcmuaf.fit.controller.api.users.User" %>
<%@ page import="vn.edu.hcmuaf.fit.until.SessionUntil" %>
<%@ page import="vn.edu.hcmuaf.fit.constant.Variable" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.orders.Order" %>
<%@ page import="java.util.Map" %>
<%@ page import="java.util.List" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.cartItems.CartItem" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="vn.edu.hcmuaf.fit.helper.Statics" %>
<%@ page import="java.util.Queue" %>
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
        <style>
            body {
                background-color: #eee;
            }
        </style>
    </content>

</head>

<body class="fixed-sn mdb-skin">

<!--Double navigation-->
<!--/.Double navigation-->
<main class="mt-1">
    <%
        User user = (User) SessionUntil.get(request, Variable.Global.ADMIN.toString());
        Map<CartItem, Integer> cartItems = (Map<CartItem, Integer>) request.getAttribute("cartItems");
        Map<String, Integer> map = (Map<String, Integer>) request.getAttribute("map");
        Map<String, Integer> map3 = (Map<String, Integer>) request.getAttribute("map3");
        Map<String, Integer> map4 = (Map<String, Integer>) request.getAttribute("map4");
        Map<String, List<String>> map2 = (Map<String, List<String>>) request.getAttribute("map2");
        int numberOrder = (int) request.getAttribute("numberOrder");
        int numberUser = (int) request.getAttribute("numberUser");
        int numberAgency = (int) request.getAttribute("numberAgency");
        int numberCustomer = (int) request.getAttribute("numberCustomer");
        int numberSale = (int) request.getAttribute("numberSale");
        int numberVendor = (int) request.getAttribute("numberVendor");
        int numberPromote = (int) request.getAttribute("numberPromote");
        int numberEndow = (int) request.getAttribute("numberEndow");
        Queue<String> keyw = Statics.keyWords;

        int adminOn = Statics.adminO.size();
        int userOn = Statics.user0.size();
        Map<String, Integer> vis = Statics.visits;

        Integer pass = (Integer) request.getAttribute("pass");
        Integer facebook = (Integer) request.getAttribute("facebook");
        Integer google = (Integer) request.getAttribute("google");


    %>
    <div class="container-fluid panel-scroll">

        <div id="container">
            <div class="row col col-12 col-sm-12 col-md-12 col-lg-12 ml-auto mr-auto float-none pl-1 pr-0">
                <div class="col col-12 p-0">
                    <div class="container-fluid ">

                        <!-- Section: Block Content -->
                        <section>

                            <style>
                                .footer-hover {
                                    background-color: rgba(0, 0, 0, 0.1);
                                    -webkit-transition: all .3s ease-in-out;
                                    transition: all .3s ease-in-out
                                }

                                .footer-hover:hover {
                                    background-color: rgba(0, 0, 0, 0.2)
                                }

                                .text-black-40 {
                                    color: rgba(0, 0, 0, 0.4)
                                }
                            </style>

                            <!-- Grid row -->
                            <div class="row">

                                <!-- Grid column -->
                                <div class="col-md-6 col-lg-3 mb-4 pl-0">

                                    <!-- Card -->
                                    <div class="card primary-color white-text">
                                        <div class="card-body d-flex justify-content-between align-items-center">
                                            <div>
                                                <p class="h2-responsive font-weight-bold mt-n2 mb-0"><%=numberOrder%>
                                                </p>
                                                <p class="mb-0">Orders</p>
                                            </div>
                                            <div>
                                                <i class="fas fa-shopping-bag fa-4x text-black-40"></i>
                                            </div>
                                        </div>
                                        <a class="card-footer footer-hover small text-center white-text border-0 p-2"
                                           href="/admin/manage/order">More
                                            info<i class="fas fa-arrow-circle-right pl-2"></i></a>
                                    </div>
                                    <!-- Card -->

                                </div>
                                <!-- Grid column -->

                                <!-- Grid column -->
                                <div class="col-md-6 col-lg-3 mb-4 pl-0">

                                    <!-- Card -->
                                    <div class="card warning-color white-text">
                                        <div class="card-body d-flex justify-content-between align-items-center">
                                            <div>
                                                <p class="h2-responsive font-weight-bold mt-n2 mb-0"><%=numberAgency%>
                                                </p>
                                                <p class="mb-0"> Agencys</p>
                                            </div>
                                            <div>
                                                <i class="fa-solid fa-code-branch fa-4x text-black-40"></i>
                                            </div>
                                        </div>
                                        <a class="card-footer footer-hover small text-center white-text border-0 p-2"
                                           href="/admin/manage/people/user">More
                                            info<i class="fas fa-arrow-circle-right pl-2"></i></a>
                                    </div>
                                    <!-- Card -->

                                </div>
                                <!-- Grid column -->

                                <!-- Grid column -->
                                <div class="col-md-6 col-lg-3 mb-4 pl-0">

                                    <!-- Card -->
                                    <div class="card light-blue lighten-1 white-text">
                                        <div class="card-body d-flex justify-content-between align-items-center">
                                            <div>
                                                <p class="h2-responsive font-weight-bold mt-n2 mb-0"><%=numberUser%>
                                                </p>
                                                <p class="mb-0">Users</p>
                                            </div>
                                            <div>
                                                <i class="fas fa-user-plus fa-4x text-black-40"></i>
                                            </div>
                                        </div>
                                        <a class="card-footer footer-hover small text-center white-text border-0 p-2"
                                           href="/admin/manage/agency">More
                                            info<i class="fas fa-arrow-circle-right pl-2"></i></a>
                                    </div>
                                    <!-- Card -->

                                </div>
                                <!-- Grid column -->

                                <!-- Grid column -->
                                <div class="col-md-6 col-lg-3 mb-4 pl-0">

                                    <!-- Card -->
                                    <div class="card red accent-2 white-text">
                                        <div class="card-body d-flex justify-content-between align-items-center">
                                            <div>
                                                <p class="h2-responsive font-weight-bold mt-n2 mb-0"><%=numberCustomer%>
                                                </p>
                                                <p class="mb-0">Customer</p>
                                            </div>
                                            <div>
                                                <i class="fas fa-chart-pie fa-4x text-black-40"></i>
                                            </div>
                                        </div>
                                        <a class="card-footer footer-hover small text-center white-text border-0 p-2"
                                           href="/admin/manage/people/customer">More
                                            info<i class="fas fa-arrow-circle-right pl-2"></i></a>
                                    </div>
                                    <!-- Card -->

                                </div>
                                <!-- Grid column -->

                            </div>
                            <!-- Grid row -->

                        </section>
                        <!-- Section: Block Content -->

                    </div>
                    <div class="container-fluid ">

                        <!-- Section: Block Content -->
                        <section>

                            <style>
                                .footer-hover {
                                    background-color: rgba(0, 0, 0, 0.1);
                                    -webkit-transition: all .3s ease-in-out;
                                    transition: all .3s ease-in-out
                                }

                                .footer-hover:hover {
                                    background-color: rgba(0, 0, 0, 0.2)
                                }

                                .text-black-40 {
                                    color: rgba(0, 0, 0, 0.4)
                                }
                            </style>

                            <!-- Grid row -->
                            <div class="row">

                                <!-- Grid column -->
                                <div class="col-md-6 col-lg-3 mb-4 pl-0">

                                    <!-- Card -->
                                    <div class="card warning-color-dark white-text">
                                        <div class="card-body d-flex justify-content-between align-items-center">
                                            <div>
                                                <p class="h2-responsive font-weight-bold mt-n2 mb-0"><%=numberVendor%>
                                                </p>
                                                <p class="mb-0">Vendor</p>
                                            </div>
                                            <div>
                                                <i class="fa-solid fa-person-pregnant fa-4x text-black-40"></i>
                                            </div>
                                        </div>
                                        <a class="card-footer footer-hover small text-center white-text border-0 p-2"
                                           href="/admin/manage/vendor">More
                                            info<i class="fas fa-arrow-circle-right pl-2"></i></a>
                                    </div>
                                    <!-- Card -->

                                </div>
                                <!-- Grid column -->

                                <!-- Grid column -->
                                <div class="col-md-6 col-lg-3 mb-4 pl-0">

                                    <!-- Card -->
                                    <div class="card danger-color-dark white-text">
                                        <div class="card-body d-flex justify-content-between align-items-center">
                                            <div>
                                                <p class="h2-responsive font-weight-bold mt-n2 mb-0"><%=numberSale%>
                                                </p>
                                                <p class="mb-0">Sales</p>
                                            </div>
                                            <div>
                                                <i class="fas fa-chart-bar fa-4x text-black-40"></i>
                                            </div>
                                        </div>
                                        <a class="card-footer footer-hover small text-center white-text border-0 p-2"
                                           href="/admin/manage/phone/sale">More
                                            info<i class="fas fa-arrow-circle-right pl-2"></i></a>
                                    </div>
                                    <!-- Card -->

                                </div>
                                <!-- Grid column -->

                                <!-- Grid column -->
                                <div class="col-md-6 col-lg-3 mb-4 pl-0">

                                    <!-- Card -->
                                    <div class="card success-color-dark lighten-1 white-text">
                                        <div class="card-body d-flex justify-content-between align-items-center">
                                            <div>
                                                <p class="h2-responsive font-weight-bold mt-n2 mb-0"><%=numberPromote%>
                                                </p>
                                                <p class="mb-0">Promote</p>
                                            </div>
                                            <div>
                                                <i class="fa-solid fa-gift fa-4x text-black-40"></i>
                                            </div>
                                        </div>
                                        <a class="card-footer footer-hover small text-center white-text border-0 p-2"
                                           href="/admin/manage/phone/promot">More
                                            info<i class="fas fa-arrow-circle-right pl-2"></i></a>
                                    </div>
                                    <!-- Card -->

                                </div>
                                <!-- Grid column -->

                                <!-- Grid column -->
                                <div class="col-md-6 col-lg-3 mb-4 pl-0">

                                    <!-- Card -->
                                    <div class="card secondary-color accent-2 white-text">
                                        <div class="card-body d-flex justify-content-between align-items-center">
                                            <div>
                                                <p class="h2-responsive font-weight-bold mt-n2 mb-0"><%=numberEndow%>
                                                </p>
                                                <p class="mb-0">endow</p>
                                            </div>
                                            <div>
                                                <i class="fa-solid fa-circle-dollar-to-slot fa-4x text-black-40"></i>
                                            </div>
                                        </div>
                                        <a class="card-footer footer-hover small text-center white-text border-0 p-2"
                                           href="/admin/manage/phone/endow">More
                                            info<i class="fas fa-arrow-circle-right pl-2"></i></a>
                                    </div>
                                    <!-- Card -->

                                </div>
                                <!-- Grid column -->

                            </div>
                            <!-- Grid row -->

                        </section>
                        <!-- Section: Block Content -->

                    </div>
                    <div class="row w-100 mx-auto">
                        <%if (user.get(Variable.Global.ORDER.toString()) != null) {%>
                        <div class="pl-0 col-3 my-3 ">
                            <a href="">
                                <div class="card">
                                    <div class="view overlay">
                                        <img class="card-img-top"
                                             src="https://mdbootstrap.com/img/Mockups/Lightbox/Thumbnail/img%20(67).webp"
                                             alt="Card image cap">
                                        <a href="/admin/manage/order">
                                            <div class="mask rgba-white-slight"></div>
                                        </a>
                                    </div>
                                    <div class="card-body">
                                        <h6 class="card-title  text-uppercase">Quản lí đơn hàng</h6>

                                    </div>

                                </div>

                                <!-- Card -->
                            </a>

                        </div>
                        <%}%>
                        <div class="pl-0 col-3 my-3">
                            <a href="">
                                <!-- Card -->
                                <div class="card">

                                    <!-- Card image -->
                                    <div class="view overlay">
                                        <img class="card-img-top"
                                             src="https://mdbootstrap.com/img/Mockups/Lightbox/Thumbnail/img%20(67).webp"
                                             alt="Card image cap">
                                        <a href="/admin/manage/review">
                                            <div class="mask rgba-white-slight"></div>
                                        </a>
                                    </div>
                                    <div class="card-body">
                                        <h6 class="card-title  text-uppercase">Quản lí đánh giá</h6>
                                    </div>
                                </div>
                            </a>

                        </div>
                        <%if (user.get(Variable.Global.PHONE.toString()) != null) {%>
                        <div class="pl-0 col-3 my-3">
                            <a href="">
                                <!-- Card -->
                                <div class="card">

                                    <!-- Card image -->
                                    <div class="view overlay">
                                        <img class="card-img-top"
                                             src="https://mdbootstrap.com/img/Mockups/Lightbox/Thumbnail/img%20(67).webp"
                                             alt="Card image cap">
                                        <a href="/admin/manage/phone">
                                            <div class="mask rgba-white-slight"></div>
                                        </a>
                                    </div>

                                    <!-- Card content -->
                                    <div class="card-body">

                                        <!-- Title -->
                                        <h6 class="card-title  text-uppercase">Quản lí sản phẩm</h6>

                                    </div>

                                </div>

                                <!-- Card -->
                            </a>

                        </div>
                        <%}%>
                        <%if (user.get("PEOPLE") != null) {%>
                        <div class="pl-0 col-3 my-3">
                            <a href="">
                                <div class="card">
                                    <div class="view overlay">
                                        <img class="card-img-top"
                                             src="https://mdbootstrap.com/img/Mockups/Lightbox/Thumbnail/img%20(67).webp"
                                             alt="Card image cap">
                                        <a href="/admin/manage/people/user">
                                            <div class="mask rgba-white-slight"></div>
                                        </a>
                                    </div>
                                    <div class="card-body">
                                        <h6 class="card-title  text-uppercase">Quản lí User</h6>
                                    </div>
                                </div>
                            </a>
                        </div>
                        <%}%>
                        <%if (user.get("SYSTEM") != null) {%>
                        <div class="pl-0 col-3 my-3">
                            <a href="">
                                <div class="card">
                                    <div class="view overlay">
                                        <img class="card-img-top"
                                             src="https://mdbootstrap.com/img/Mockups/Lightbox/Thumbnail/img%20(67).webp"
                                             alt="Card image cap">
                                        <a href="/admin/system/log">
                                            <div class="mask rgba-white-slight"></div>
                                        </a>
                                    </div>
                                    <div class="card-body">
                                        <h6 class="card-title  text-uppercase">Log</h6>
                                    </div>
                                </div>
                            </a>
                        </div>
                        <%}%>
                        <%if (user.get("INFO") != null) {%>
                        <div class="pl-0 col-3 my-3">
                            <a href="">
                                <div class="card">
                                    <div class="view overlay">
                                        <img class="card-img-top"
                                             src="https://mdbootstrap.com/img/Mockups/Lightbox/Thumbnail/img%20(67).webp"
                                             alt="Card image cap">
                                        <a href="/admin/info">
                                            <div class="mask rgba-white-slight"></div>
                                        </a>
                                    </div>
                                    <div class="card-body">
                                        <h6 class="card-title  text-uppercase">Thông tin</h6>
                                    </div>
                                </div>
                            </a>
                        </div>
                        <%}%>
                    </div>

                    <section class="my-3">
                        <div class="row">
                            <div class="col-6">
                                <canvas id="lineChart"></canvas>
                            </div>
                            <div class="col-6">
                                <canvas id="polarChart"></canvas>
                            </div>
                        </div>

                    </section>
                    <section class="section my-3">
                        <div class="row">
                            <div class="col-6">
                                <canvas id="pieChart"></canvas>
                            </div>
                            <div class="col-6">
                                <canvas id="doughnutChart"></canvas>
                            </div>
                        </div>

                    </section>
                    <!--Section: Block Content-->
                    <section class="my-3">

                        <div class="card">
                            <div class="card-body mr-md-1">

                                <!--Grid row-->
                                <div class="row mb-3">
                                    <div class="col-md-4 mb-1 mb-md-0">

                                        <h5 class="text-center font-weight-bold mb-4">E-commerce data</h5>

                                        <div class="d-flex justify-content-between">
                                            <small class="text-muted">Add products to cart</small>
                                            <small><span><strong>160</strong></span>/<span></span>200</small>
                                        </div>
                                        <div class="progress md-progress">
                                            <div class="progress-bar bg-success" role="progressbar" style="width: 55%"
                                                 aria-valuenow="55"
                                                 aria-valuemin="0" aria-valuemax="100"></div>
                                        </div>

                                        <div class="d-flex justify-content-between">
                                            <small class="text-muted">Complete Purchase</small>
                                            <small><span><strong>310</strong></span>/<span></span>400</small>
                                        </div>
                                        <div class="progress md-progress">
                                            <div class="progress-bar bg-info" role="progressbar" style="width: 80%"
                                                 aria-valuenow="80"
                                                 aria-valuemin="0" aria-valuemax="100"></div>
                                        </div>

                                        <div class="d-flex justify-content-between">
                                            <small class="text-muted">Visit Premium Page</small>
                                            <small><span><strong>480</strong></span>/<span></span>800</small>
                                        </div>
                                        <div class="progress md-progress">
                                            <div class="progress-bar bg-warning" role="progressbar" style="width: 45%"
                                                 aria-valuenow="45"
                                                 aria-valuemin="0" aria-valuemax="100"></div>
                                        </div>

                                        <div class="d-flex justify-content-between">
                                            <small class="text-muted">Send Inquiries</small>
                                            <small><span><strong>250</strong></span>/<span></span>500</small>
                                        </div>
                                        <div class="progress md-progress">
                                            <div class="progress-bar bg-danger" role="progressbar" style="width: 100%"
                                                 aria-valuenow="100"
                                                 aria-valuemin="0" aria-valuemax="100"></div>
                                        </div>

                                    </div>
                                    <!--Grid column-->
                                    <div class="col-md-8 mb-4">

                                        <canvas id="barChart" height="100"></canvas>

                                    </div>

                                </div>
                                <div class="row text-center">
                                    <div class="col-md-4 mb-4 mb-md-0">

                                        <p class="text-success mb-1"><i class="fas fa-caret-up mr-2"></i>17%</p>
                                        <p class="font-weight-bold mb-1">$35 210</p>
                                        <p class="text-uppercase mb-md-0">Sales</p>

                                    </div>
                                    <!--Grid column-->

                                    <!--Grid column-->
                                    <div class="col-md-4 mb-4 mb-md-0">

                                        <p class="text-danger mb-1"><i class="fas fa-caret-down mr-2"></i>17%</p>
                                        <p class="font-weight-bold mb-1">4 578</p>
                                        <p class="text-uppercase mb-md-0">Subscriptions</p>

                                    </div>
                                    <!--Grid column-->

                                    <!--Grid column-->
                                    <div class="col-md-4 mb-0">

                                        <p class="text-dark mb-1"><i class="fas fa-caret-left mr-2"></i>0%</p>
                                        <p class="font-weight-bold mb-1">678 934</p>
                                        <p class="text-uppercase mb-0">Traffic</p>

                                    </div>
                                    <!--Grid column-->

                                </div>
                                <!--Grid row-->

                            </div>
                        </div>


                    </section>
                    <section class="my-3">

                        <div class="card">
                            <div class="card-body mr-md-1">

                                <!--Grid row-->
                                <div class="row mb-3">

                                    <!--Grid column-->
                                    <div class="col-md-8 mb-4">

                                        <canvas id="horizontalBar" height="100"></canvas>

                                    </div>
                                    <!--Grid column-->

                                    <!--Grid column-->
                                    <div class="col-md-4 mb-1 mb-md-0">

                                        <h5 class="text-center font-weight-bold mb-4">E-commerce data</h5>

                                        <div class="d-flex justify-content-between">
                                            <small class="text-muted">Add products to cart</small>
                                            <small><span><strong>160</strong></span>/<span></span>200</small>
                                        </div>
                                        <div class="progress md-progress">
                                            <div class="progress-bar bg-success" role="progressbar" style="width: 55%"
                                                 aria-valuenow="55"
                                                 aria-valuemin="0" aria-valuemax="100"></div>
                                        </div>

                                        <div class="d-flex justify-content-between">
                                            <small class="text-muted">Complete Purchase</small>
                                            <small><span><strong>310</strong></span>/<span></span>400</small>
                                        </div>
                                        <div class="progress md-progress">
                                            <div class="progress-bar bg-info" role="progressbar" style="width: 80%"
                                                 aria-valuenow="80"
                                                 aria-valuemin="0" aria-valuemax="100"></div>
                                        </div>

                                        <div class="d-flex justify-content-between">
                                            <small class="text-muted">Visit Premium Page</small>
                                            <small><span><strong>480</strong></span>/<span></span>800</small>
                                        </div>
                                        <div class="progress md-progress">
                                            <div class="progress-bar bg-warning" role="progressbar" style="width: 45%"
                                                 aria-valuenow="45"
                                                 aria-valuemin="0" aria-valuemax="100"></div>
                                        </div>

                                        <div class="d-flex justify-content-between">
                                            <small class="text-muted">Send Inquiries</small>
                                            <small><span><strong>250</strong></span>/<span></span>500</small>
                                        </div>
                                        <div class="progress md-progress">
                                            <div class="progress-bar bg-danger" role="progressbar" style="width: 100%"
                                                 aria-valuenow="100"
                                                 aria-valuemin="0" aria-valuemax="100"></div>
                                        </div>

                                    </div>
                                    <!--Grid column-->

                                </div>
                                <!--Grid row-->

                                <!--Grid row-->
                                <div class="row text-center">

                                    <!--Grid column-->
                                    <div class="col-md-4 mb-4 mb-md-0">

                                        <p class="text-success mb-1"><i class="fas fa-caret-up mr-2"></i>17%</p>
                                        <p class="font-weight-bold mb-1">$35 210</p>
                                        <p class="text-uppercase mb-md-0">Sales</p>

                                    </div>
                                    <!--Grid column-->

                                    <!--Grid column-->
                                    <div class="col-md-4 mb-4 mb-md-0">

                                        <p class="text-danger mb-1"><i class="fas fa-caret-down mr-2"></i>17%</p>
                                        <p class="font-weight-bold mb-1">4 578</p>
                                        <p class="text-uppercase mb-md-0">Subscriptions</p>

                                    </div>
                                    <!--Grid column-->

                                    <!--Grid column-->
                                    <div class="col-md-4 mb-0">

                                        <p class="text-dark mb-1"><i class="fas fa-caret-left mr-2"></i>0%</p>
                                        <p class="font-weight-bold mb-1">678 934</p>
                                        <p class="text-uppercase mb-0">Traffic</p>

                                    </div>
                                    <!--Grid column-->

                                </div>
                                <!--Grid row-->

                            </div>
                        </div>


                    </section>
                    <!--Section: Block Content-->


                    <section class="section">

                        <!-- Grid row -->
                        <div class="row">

                            <!-- Grid column -->
                            <div class="col-md-12 col-lg-4">

                                <div class="card mb-4">

                                    <div class="card-body">

                                        <div class="table-responsive">

                                            <table class="table large-header">

                                                <thead>

                                                <tr>
                                                    <th class="font-weight-bold"><strong>Keywords</strong></th>
                                                </tr>

                                                </thead>

                                                <tbody>
                                                <%
                                                    if (!keyw.isEmpty()) {
                                                        for (String ss3 : keyw
                                                        ) {

                                                %>
                                                <tr>
                                                    <td><%=ss3%>
                                                    </td>
                                                </tr
                                                <% }
                                                }%>
                                                </tbody>
                                            </table>
                                        </div>

                                        <button
                                                class="btn btn-flat grey lighten-3 btn-rounded waves-effect float-right font-weight-bold btn-dash">
                                            View
                                            full report
                                        </button>

                                    </div>

                                </div>

                            </div>

                            <div class="col-lg-8 col-md-12 pl-0">

                                <div class="card mb-4">

                                    <div class="card-body">

                                        <table class="table large-header">

                                            <thead>
                                            <tr>
                                                <th class="font-weight-bold"><strong>phone name</strong></th>
                                                <th class="font-weight-bold"><strong>color</strong></th>
                                                <th class="font-weight-bold"><strong>count</strong></th>
                                            </tr>
                                            </thead>

                                            <tbody>
                                            <%
                                                if (!cartItems.isEmpty()) {
                                                    List<CartItem> key = new ArrayList<>(cartItems.keySet());
                                                    for (CartItem cc : key
                                                    ) {

                                            %>
                                            <tr>
                                                <td><%=cc._phoneCap().buildName()%>
                                                </td>
                                                <td><%=cc._phoneColor()._color().getName()%>
                                                </td>
                                                <td><%=cartItems.get(cc)%>
                                                </td>
                                            </tr>
                                            <%
                                                    }
                                                }
                                            %>
                                            </tbody>
                                        </table>

                                        <button
                                                class="btn btn-flat grey lighten-3 btn-rounded waves-effect font-weight-bold float-right btn-dash">
                                            View
                                            full report
                                        </button>

                                    </div>

                                </div>

                            </div>
                            <!-- Grid column -->

                        </div>
                        <!-- Grid row -->

                    </section>
                    <section class="section my-3">
                        <div class="row">
                            <div class="col-md-6 mb-2  ">

                                <!-- Card -->
                                <div class="card">

                                    <!-- Card Data -->
                                    <div class="row mt-4 mb-3">

                                        <div class="col-md-3 col-3 text-left pl-4">

                                            <!-- Facebook -->
                                            <a class="p-2 m-2 fa-lg fb-ic"><i
                                                    class="fab fa-facebook-f fa-2x red-text"> </i></a>

                                        </div>

                                        <div class="col-md-9 col-9 text-right pr-5">

                                            <p class="font-small grey-text mb-1">facebook Users</p>
                                            <h5 class="ml-4 mb-2 font-weight-bold"><%=facebook%>
                                            </h5>

                                        </div>
                                    </div>
                                    <!-- Card Data -->

                                </div>
                                <!-- Card -->

                                <!-- Card -->
                                <div class="card mt-4">

                                    <!-- Card Data -->
                                    <div class="row mt-4 mb-3">

                                        <div class="col-md-3 col-3 text-left pl-4">

                                            <!-- Facebook -->
                                            <a class="p-2 m-2 fa-lg fb-ic"><i
                                                    class="fab fa-google-plus-g fa-2x red-text"> </i></a>

                                        </div>

                                        <div class="col-md-9 col-9 text-right pr-5">

                                            <p class="font-small grey-text mb-1">Google+ Users</p>
                                            <h5 class="ml-4 mb-2 font-weight-bold"><%=google%>
                                            </h5>

                                        </div>
                                    </div>
                                    <!-- Card Data -->

                                </div>
                                <div class="card mt-4">

                                    <!-- Card Data -->
                                    <div class="row mt-4 mb-3">

                                        <div class="col-md-3 col-3 text-left pl-4">

                                            <!-- Facebook -->
                                            <a class="p-2 m-2 fa-lg fb-ic"> <i
                                                    class="fa-solid fa-key fa-2x red-text"></i></a>

                                        </div>

                                        <div class="col-md-9 col-9 text-right pr-5">

                                            <p class="font-small grey-text mb-1">Password Users</p>
                                            <h5 class="ml-4 mb-2 font-weight-bold"><%=pass%>
                                            </h5>

                                        </div>
                                    </div>
                                    <!-- Card Data -->

                                </div>


                                <!-- Card -->
                                <!-- Card -->

                            </div>
                            <!-- Grid column -->

                            <!-- Grid column -->
                            <div class="col-md-6 mb-2 ml-0 ">

                                <!-- Card -->
                                <div class="card mb-4">

                                    <div class="card-body">

                                        <div class="table-responsive">

                                            <table class="table large-header mb-1">

                                                <thead>
                                                <tr>
                                                    <th class="font-weight-bold"><strong>Page</strong></th>
                                                    <th class="font-weight-bold"><strong>Visits</strong></th>
                                                </tr>
                                                </thead>

                                                <tbody>

                                                <%
                                                    List<String> keys = new ArrayList<>(vis.keySet());
                                                    if (!keys.isEmpty()) {
                                                        for (String ss : keys
                                                        ) {


                                                %>

                                                <tr>
                                                    <td><%=ss%>
                                                    </td>
                                                    <td><%=vis.get(ss)%>
                                                    </td>
                                                </tr>
                                                <%
                                                        }
                                                    }
                                                %>
                                                </tbody>

                                            </table>

                                        </div>

                                        <button
                                                class="btn btn-flat grey lighten-3 btn-rounded waves-effect float-right font-weight-bold btn-dash">
                                            View
                                            full report
                                        </button>

                                    </div>

                                </div>
                                <!-- Card -->
                                <div class="card mt-4">

                                    <!-- Card Data -->
                                    <div class="row mt-4 mb-3">

                                        <div class="col-md-3 col-3 text-left pl-4">

                                            <!-- Facebook -->
                                            <a class="p-2 m-2 fa-lg fb-ic">

                                                <i class="fa-solid fa-user-gear  fa-2x red-text"></i>
                                            </a>
                                        </div>

                                        <div class="col-md-9 col-9 text-right pr-5">

                                            <p class="font-small grey-text mb-1">admin</p>
                                            <h5 class="ml-4 mb-2 font-weight-bold"><%=adminOn%>
                                            </h5>

                                        </div>
                                    </div>
                                    <!-- Card Data -->

                                </div>
                                <div class="card mt-4">

                                    <!-- Card Data -->
                                    <div class="row mt-4 mb-3">

                                        <div class="col-md-3 col-3 text-left pl-4">

                                            <!-- Facebook -->
                                            <a class="p-2 m-2 fa-lg fb-ic">
                                                <i class="fa-solid fa-user-check fa-2x red-text"></i>
                                            </a>

                                        </div>
                                        <div class="col-md-9 col-9 text-right pr-5">

                                            <p class="font-small grey-text mb-1">user</p>
                                            <h5 class="ml-4 mb-2 font-weight-bold"><%=userOn%>
                                            </h5>

                                        </div>
                                    </div>
                                    <!-- Card Data -->

                                </div>
                                <!-- Card -->
                            </div>
                        </div>
                    </section>

                </div>
            </div>
        </div>
    </div>

</main>
<content tag="local_script">
    <script src="../../lib/mdb4/js/addons-pro/simple-charts.min.js"></script>

    <script>

        var ctxB = document.getElementById("barChart").getContext('2d');
        var myBarChart = new Chart(ctxB, {
            type: 'bar',
            data: {
                labels: ["Red", "Blue", "Yellow", "Green", "Purple", "Orange"],
                datasets: [{
                    label: '# of Votes',
                    data: [12, 19, 3, 5, 2, 3],
                    backgroundColor: [
                        'rgba(255, 99, 132, 0.2)',
                        'rgba(54, 162, 235, 0.2)',
                        'rgba(255, 206, 86, 0.2)',
                        'rgba(75, 192, 192, 0.2)',
                        'rgba(153, 102, 255, 0.2)',
                        'rgba(255, 159, 64, 0.2)'
                    ],
                    borderColor: [
                        'rgba(255,99,132,1)',
                        'rgba(54, 162, 235, 1)',
                        'rgba(255, 206, 86, 1)',
                        'rgba(75, 192, 192, 1)',
                        'rgba(153, 102, 255, 1)',
                        'rgba(255, 159, 64, 1)'
                    ],
                    borderWidth: 1
                }]
            },
            options: {
                scales: {
                    yAxes: [{
                        ticks: {
                            beginAtZero: true
                        }
                    }]
                }
            }
        });
        new Chart(document.getElementById("horizontalBar"), {
            "type": "horizontalBar",
            "data": {
                "labels": ["Red", "Orange", "Yellow", "Green", "Blue", "Purple", "Grey"],
                "datasets": [{
                    "label": "My First Dataset",
                    "data": [22, 33, 55, 12, 86, 23, 14],
                    "fill": false,
                    "backgroundColor": ["rgba(255, 99, 132, 0.2)", "rgba(255, 159, 64, 0.2)",
                        "rgba(255, 205, 86, 0.2)", "rgba(75, 192, 192, 0.2)", "rgba(54, 162, 235, 0.2)",
                        "rgba(153, 102, 255, 0.2)", "rgba(201, 203, 207, 0.2)"
                    ],
                    "borderColor": ["rgb(255, 99, 132)", "rgb(255, 159, 64)", "rgb(255, 205, 86)",
                        "rgb(75, 192, 192)", "rgb(54, 162, 235)", "rgb(153, 102, 255)", "rgb(201, 203, 207)"
                    ],
                    "borderWidth": 1
                }]
            },
            "options": {
                "scales": {
                    "xAxes": [{
                        "ticks": {
                            "beginAtZero": true
                        }
                    }]
                }
            }
        });
        //pie
        var label6 = [];
        var data6 = [];

        <%
if(!map4.isEmpty()){
        for (Map.Entry<String, Integer> entry : map4.entrySet()) { %>
        label6.push(" <%= entry.getKey() %> ");
        data6.push(<%= entry.getValue() %>);
        <% }
        }%>

        var ctxP = document.getElementById("pieChart").getContext('2d');
        var myPieChart = new Chart(ctxP, {
            type: 'pie',
            data: {
                labels: label6,
                datasets: [{
                    data: data6,
                    backgroundColor: ["#F7464A", "#46BFBD", "#FDB45C", "#949FB1", "#4D5360"],
                    hoverBackgroundColor: ["#FF5A5E", "#5AD3D1", "#FFC870", "#A8B3C5", "#616774"]
                }]
            },
            options: {
                responsive: true
            }
        });
        //
        var labels = [];
        var data = [];

        <%
         if(!map.isEmpty()){ for (Map.Entry<String, Integer> entry : map.entrySet()) { %>
        labels.push("<%= entry.getKey() %>");
        data.push(<%= entry.getValue() %>);
        <% } }%>
        //doughnut
        var ctxD = document.getElementById("doughnutChart").getContext('2d');
        var myLineChart = new Chart(ctxD, {
            type: 'doughnut',
            data: {
                labels: labels,
                datasets: [{
                    data: data,
                    backgroundColor: ["#F7464A", "#46BFBD", "#FDB45C", "#949FB1", "#4D5360"],
                    hoverBackgroundColor: ["#FF5A5E", "#5AD3D1", "#FFC870", "#A8B3C5", "#616774"]
                }]
            },
            options: {
                responsive: true
            }
        });
        //line
        var labels2 = [];
        var data2 = [];
        var data3 = [];

        <%

         if(!map2.isEmpty()){
         for (Map.Entry<String, List<String>> entry : map2.entrySet()) { %>
        labels2.push("Tháng <%= entry.getKey() %> ");
        data2.push(<%= entry.getValue().get(0) %>);
        data3.push(<%= entry.getValue().get(1)%>);
        <% }
         }%>

        var ctxL = document.getElementById("lineChart").getContext('2d');
        var myLineChart = new Chart(ctxL, {
            type: 'line',
            data: {
                labels: labels2,
                datasets: [{
                    label: "My First dataset",
                    data: data2,
                    backgroundColor: [
                        'rgba(105, 0, 132, .2)',
                    ],
                    borderColor: [
                        'rgba(200, 99, 132, .7)',
                    ],
                    borderWidth: 2
                },
                    {
                        label: "My Second dataset",
                        data: data3,
                        backgroundColor: [
                            'rgba(0, 137, 132, .2)',
                        ],
                        borderColor: [
                            'rgba(0, 10, 130, .7)',
                        ],
                        borderWidth: 2
                    }
                ]
            },
            options: {
                responsive: true
            }
        });
        //polar
        var label5 = [];
        var data5 = [];

        <%
if(!map3.isEmpty()){
        for (Map.Entry<String, Integer> entry : map3.entrySet()) { %>
        label5.push(" <%= entry.getKey() %> ");
        data5.push(<%= entry.getValue() %>);
        <% }
        }%>
        var ctxPA = document.getElementById("polarChart").getContext('2d');
        var myPolarChart = new Chart(ctxPA, {
            type: 'polarArea',
            data: {
                labels: label5,
                datasets: [{
                    data: data5,
                    backgroundColor: ["rgba(219, 0, 0, 0.1)", "rgba(0, 165, 2, 0.1)", "rgba(255, 195, 15, 0.2)",
                        "rgba(55, 59, 66, 0.1)", "rgba(0, 0, 0, 0.3)"
                    ],
                    hoverBackgroundColor: ["rgba(219, 0, 0, 0.2)", "rgba(0, 165, 2, 0.2)",
                        "rgba(255, 195, 15, 0.3)", "rgba(55, 59, 66, 0.1)", "rgba(0, 0, 0, 0.4)"
                    ]
                }]
            },
            options: {
                responsive: true
            }
        });
    </script>

    <script src="/src/js/admin/form.js"></script>
</content>
</body>

</html>

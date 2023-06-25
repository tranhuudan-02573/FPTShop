<%@ page import="java.util.*" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.users.User" %>
<%@ page import="vn.edu.hcmuaf.fit.until.SessionUntil" %>
<%@ page import="vn.edu.hcmuaf.fit.constant.Variable" %>
<%@ page import="vn.edu.hcmuaf.fit.helper.FormatMoney" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.brands.Brand" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.images.Image" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.models.Model" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.phones.Phone" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.phoneCap.PhoneCap" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.phoneColor.PhoneColor" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.phonePromot.PhonePromot" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.phoneSpec.PhoneSpec" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.specType.SpecType" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.imageColor.ImageColor" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.phoneEndow.PhoneEndow" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.phones.PhoneDAO" %>
<%@ page import="vn.edu.hcmuaf.fit.until.CookieUntil" %>
<%@ page import="vn.edu.hcmuaf.fit.until.TranportUntil" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.agency.Agency" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.agency.AgencyDAO" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@include file="/common/taglib.jsp" %>
<%@ page buffer="8192kb" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
    <content tag="local_style">

        <style>
            .my-custom-scrollbar {
                position: relative;
                height: 200px;
                overflow: auto;
            }

            .table-wrapper-scroll-y {
                display: block;
            }

            .style-product .form-check:has(.form-check-input[type="radio"]:checked) {
                border: 1px solid #d70018 !important;

            }

            .style-product .form-check:has(.form-check-input[type="radio"]:not(:checked)) {
                border: 1px solid #d7d7d7 !important;
            }

            .style-product .form-check-input[type="radio"]:not(:checked) + label::before {
                border-radius: 0;
                background-color: transparent !important;
                border-color: transparent;
            }

            .style-product .form-check-input[type="radio"]:checked + label::after {
                background-color: transparent !important;
                border-color: transparent;
                content: "✓";
                position: absolute;
                top: -8px;
                color: red;
                right: 0;
                left: 85%;
                border-radius: 0;
            }

            .my-custom-scrollbar tbody tr th,
            .my-custom-scrollbar tbody tr td {
                max-width: 150px;
            }

            .my-custom-scrollbar {
                position: relative;
                height: 500px;
                overflow: auto;
            }

            .table-wrapper-scroll-y {
                display: block;
            }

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

            .carousel .carousel-indicators li {
                width: 0;
                height: 0;
            }

            .carousel .carousel-indicators li.active img {
                border: 1px solid red !important;
            }

            #modalSpecifications .modal-body .table tbody > tr:nth-child(even) td > div:last-child {
                border-bottom: unset !important;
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
<body class="">
<div id="fb-root"></div>
<script async defer crossorigin="anonymous"
        src="https://connect.facebook.net/vi_VN/sdk.js#xfbml=1&version=v17.0&appId=2075125719360556&autoLogAppEvents=1"
        nonce="8lDBPxEI"></script>
<%


    User user = (User) SessionUntil.get(request, "USER");
    Phone p = (Phone) request.getAttribute("phone");


    List<ImageColor> ics = p._imageColors();
    List<Image> images = p._images();

%>
<div class="homeContent  mb-5">
    <div class="container">
        <section class="">
            <div class="row w-100 mx-auto">
                <div class="col-12">
                    <div class="row w-100 mx-auto name-product  bg-white ">
                        <h3 class="mb-0 col-12 col-sm-8 pl-0">
                            <a href="#" title=""
                               class="text-dark name-products mb-0"><%=p.getPhoneCap2(CookieUntil.get("tinh", request)).buildName()%>
                                <span class="note border-left-0"><%=p.getId()%></span>
                            </a>
                        </h3>

                        <div class="media align-items-center col-12 col-sm-4 pl-0">
                            <ul class="nav mr-2">
                                <%
                                    double avg = p.avg();
                                    if (avg != 0) {
                                        for (int i = 1; i <= 5; i++) {
                                %>
                                <li class="nav-item">
                                    <i class="fa-solid fa-star font-text" aria-hidden="true"></i>
                                </li>
                                <%
                                        }
                                    }
                                %>

                            </ul>
                            <div class="media-body d-flex justify-content-between  align-items-center ">
										<span>
											<a href="#review" title="" id="tit_review"
                                               class="text-dark font-text"><%=p._reviews().size()%> khách hàng đánh giá</a>


										</span>
                                <span>  <a>

                                                <%if (p.checkPhoneCap(CookieUntil.get("tinh", request)).getStatus().equalsIgnoreCase("còn hàng")) {%>số lượng còn lại:
                                                <%=p.checkPhoneCap(CookieUntil.get("tinh", request)).getQuantity()%>
                                            <%} else {%><%=p.getPhoneCap2(CookieUntil.get("tinh", request)).getStatus()%>
                                                <%}%>
                                            </a></span>
                            </div>
                        </div>

                    </div>
                    <hr/>

                    <div class="products-iphone bg-white  ">
                        <div class="row w-100 mx-auto">
                            <!--end col-xl-4-->
                            <div class="col-xl-4 pl-0">
                                <div class="d-flex justify-content-between align-items-center">
                                    <a href=""
                                       class="d-flex justify-content-center align-items-center  hvr-pulse-shrink">
                                        <i class="fa-regular fa-square-plus fa-sm mr-2"></i> so
                                        sánh
                                    </a>
                                    <%if (!p.checkPhoneCap(CookieUntil.get("tinh", request)).getStatus().equalsIgnoreCase("tạm ngừng bán")) {%>
                                    <a href="" id="add-wish"
                                       class="add-wish d-flex justify-content-center align-items-center  hvr-pulse-shrink"
                                       val="<%=p.getId()%>"
                                       val1="<%=p.getPhoneCap2(CookieUntil.get("tinh",request)).getCapId()%>"
                                       val2="<%=p.getPhoneColor2().getColorId()%>"

                                    >
                                        <i class="fa-regular fa-heart fa-sm mr-2"></i> yêu thích
                                    </a>
                                    <%}%>
                                </div>
                                <div id="carouselSlideImg" class="carousel slide pointer-event mb-4"
                                     data-ride="carousel">
                                    <div class="carousel-inner" id="carousel-inner1">


                                        <%
                                            if (!images.isEmpty()) {
                                                for (int i = 0; i < images.size(); i++) {

                                        %>
                                        <div class="carousel-item text-center <%=(ics.isEmpty()&&i==0)?"active":""%> ">
                                            <a data-caption="<%=images.get(i).getName()%>" data-fancybox="gallery"
                                               data-src="<%=images.get(i).getLink()%>">
                                                <img src="<%=images.get(i).getLink()%>" alt="" class="img-fluid"
                                                     style="width: 300px;height:300px;">
                                            </a>
                                        </div>
                                        <%
                                                }
                                            }
                                        %>
                                        <%
                                            if (!ics.isEmpty()) {
                                                for (int i = 0; i < ics.size(); i++) {
                                        %>
                                        <div class="carousel-item text-center imagecolor <%=(i==0)?"active":""%> ">
                                            <a data-caption="<%=ics.get(i).getName()%>" data-fancybox="gallery"
                                               data-src="<%=ics.get(i).getLink()%>">
                                                <img src="<%=ics.get(i).getLink()%>" alt="" class="img-fluid"
                                                     style="width: 300px;height:300px;">
                                            </a>
                                        </div>
                                        <%
                                                }
                                            }
                                        %>
                                    </div>
                                    <a class="carousel-control-prev" href="#carouselSlideImg" role="button"
                                       data-slide="prev">
                                        <i class="fa-solid fa-circle-chevron-left fa-lg text-black-50"></i>
                                        <span class="sr-only">Previous</span>
                                    </a>
                                    <a class="carousel-control-next" href="#carouselSlideImg" role="button"
                                       data-slide="next">
                                        <i class="fa-solid fa-circle-chevron-right fa-lg text-black-50"></i>
                                        <span class="sr-only">Next</span>
                                    </a>
                                    <ol class="carousel-indicators m-0   " id="carousel-cator1"
                                        style="bottom: -100px !important;">

                                        <%
                                            if (!images.isEmpty()) {
                                                for (int i = 0; i < images.size(); i++) {%>
                                        <li data-target="#carouselSlideImg" data-slide-to="<%=i%>"
                                            class="w-100 h-100 text-center <%=(ics.isEmpty()&&i==0)?"active":""%> "
                                            style="background-color: transparent;">
                                            <div class="d-sm-block ">
                                                <br>

                                                <img class="object-fit border border-dark rounded"
                                                     style="width: 55px;height: auto;"
                                                     src="<%=images.get(i).getLink()%>">
                                            </div>
                                        </li>
                                        <%
                                                }
                                            }
                                        %>
                                        <% if (!ics.isEmpty()) {
                                            int start = ics.size();
                                            for (int i = 0; i < ics.size(); i++) {%>
                                        <li data-target="#carouselSlideImg" data-slide-to="<%=i+start%>"
                                            class="w-100 h-100 text-center imagecolor-cator <%=(i==0)?"active":""%> "
                                            style="background-color: transparent;">
                                            <div class="d-sm-block ">
                                                <br>
                                                <img class="object-fit border border-dark rounded"
                                                     style="width: 55px;height: auto;"
                                                     src="<%=ics.get(i).getLink()%>">
                                            </div>
                                        </li>
                                        <%
                                                }
                                            }
                                        %>
                                    </ol>
                                </div>
                                <div style="height: 70px;"></div>
                                <div class="card border-0 ">
                                    <div class="card-header">
                                        <i class="fa fa-clock-o text-danger" aria-hidden="true"></i>
                                        <span class="size">SẢN PHẨM NHẬN GIAO HÀNG TRONG 1 GIỜ</span>
                                    </div>
                                    <div class="mt-2" style="border: 1px dashed #d7d7d7;">
                                        <h5 class="card-title text-white bg-danger nav-link size"
                                            style="border: 1px dashed #d7d7d7;">trong hộp</h5>
                                        <ul class="list-unstyled">
                                            <li class="media nav-link active">
                                                <i class="fa fa-podcast mr-2 text-danger"
                                                   aria-hidden="true"></i>
                                                <div class="media-body">
                                                    <h5 class="mt-0 mb-1 text-dark font-text">Hàng chính hãng
                                                    </h5>

                                                </div>
                                            </li>
                                            <li class="media nav-link active ">
                                                <i class="fa fa-shopping-bag mr-2 text-danger"
                                                   aria-hidden="true"></i>
                                                <div class="media-body">
                                                    <h5 class="mt-0 mb-1 text-dark font-text">Bảo hành 12 Tháng
                                                        chính hãng
                                                    </h5>

                                                </div>
                                            </li>
                                            <li class="media nav-link active">
                                                <i class="fa fa-shopping-basket mr-2 text-danger"
                                                   aria-hidden="true"></i>
                                                <div class="media-body">
                                                    <h5 class="mt-0 mb-1 text-dark font-text">Giao hàng miễn phí
                                                        toàn quốc
                                                        trong 60 phút</h5>

                                                </div>
                                            </li>
                                            <li class="media nav-link active">
                                                <i class="fa fa-shopping-basket mr-2 text-danger"
                                                   aria-hidden="true"></i>
                                                <div class="media-body">
                                                    <h5 class="mt-0 mb-1 text-dark font-text">Bảo hành nhanh tại
                                                        FPT Shop
                                                        trên toàn quốc</h5>
                                                </div>
                                            </li>
                                        </ul>
                                    </div>

                                </div>

                            </div>
                            <div class="col-xl-4 pl-0 bg-white ">
                                <%

                                    if (p.getInstallment()) {
                                %>
                                <div class="mb-2">
                                    <span href="" class="badge badge-danger">Trả góp 0%</span>
                                </div>
                                <%

                                    }
                                %>
                                <div class="d-flex align-items-center mb-2">
                                    <strong id="price"
                                            class="prices text-danger"><%=FormatMoney.format(p.getPhoneCap2(CookieUntil.get("tinh", request)).getPriceSale())%>
                                    </strong>
                                    <strong class="pl-2"
                                            style="text-decoration: line-through;"><%=FormatMoney.format(p.getPhoneCap2(CookieUntil.get("tinh", request)).getPriceOr())%>
                                    </strong>
                                </div>

                                <div class="style-product mb-3 w-100 mx-auto row  ">
                                    <%
                                        List<PhoneCap> pcs = p._caps(CookieUntil.get("tinh", request));
                                        if (!pcs.isEmpty() && pcs.size() > 1) {
                                            for (int i = 0; i < pcs.size(); i++) {
                                    %>
                                    <div class="p-1  col-4 ">
                                        <div class="form-check p-0   rounded">
                                            <input type="radio" class="form-check-input"
                                                   id="cap-<%=pcs.get(i).getCapId()%>"
                                                   value="<%=pcs.get(i).getCapId()%>"
                                                   name="capId" <%=(Objects.equals(pcs.get(i).getCapId(), p.getPhoneCap2(CookieUntil.get("tinh",request)).getCapId()))?"checked":((i==0)?"checked":"")%>
                                            >
                                            <label class="form-check-label  px-3 "
                                                   for="cap-<%=pcs.get(i).getCapId()%>"
                                                   style="width: 96.5%; height: 100%; ">
                                                <div class="text-center">
                                                    <div class=" text-center">
                                                        <strong class="font-weight-bold  "
                                                                style="font-size: 12px;"><%=pcs.get(i)._cap().getName()%>
                                                        </strong>
                                                    </div>
                                                    <span class="font-weight-light"
                                                          style="font-size: 12px;"><%=FormatMoney.format(pcs.get(i).getPriceSale())%></span>
                                                </div>
                                            </label>
                                        </div>
                                    </div>
                                    <%
                                            }
                                        }
                                    %>
                                </div>
                                <strong class="font-weight-bold">Chọn màu</strong>
                                <div class="style-product mb-3 w-100 mx-auto row  ">
                                    <%
                                        List<PhoneColor> colors = p._colors();
                                        if (!colors.isEmpty() && colors.size() > 1) {

                                            for (PhoneColor phoneColor : colors) {

                                    %>
                                    <div class="p-1  col-4 ">
                                        <div class="form-check p-0 rounded">
                                            <input type="radio"
                                                   class=" color_input form-check-input" <%=p.getPhoneCap2(CookieUntil.get("tinh",request)).getStatus().equalsIgnoreCase("đã ngừng bán")?"disable":""%>
                                                   id="color-<%=phoneColor.getColorId()%>"
                                                   value="<%=phoneColor.getColorId()%>"<%System.out.println(p.getPhoneColor2().getColorId());%>
                                                   name="colorId" <%=(Objects.equals(p.getPhoneColor2().getColorId(), phoneColor.getColorId()))?"checked":""%>  >
                                            <label class="form-check-label  px-1 " style=" height: 100%; "
                                                   for="color-<%=phoneColor.getColorId()%>">
                                                <div class="d-flex justify-content-center align-items-center  ">
                                                    <img src="<%=phoneColor.getImg()%>"
                                                         alt="" class="img-fluid" width="40px">
                                                    <div class="">
                                                        <div class="d-block text-start">
                                                            <strong class="font-weight-bold  "
                                                                    style="font-size: 12px;"><%=phoneColor._color().getName()%>
                                                            </strong>
                                                        </div>
                                                        <span class="font-weight-light"
                                                              style="font-size: 12px;"><%=FormatMoney.format(p.getPhoneCap2(CookieUntil.get("tinh", request)).getPriceSale())%></span>
                                                    </div>
                                                </div>

                                            </label>
                                        </div>
                                    </div>
                                    <%
                                            }
                                        }
                                    %>
                                </div>

                                <div class="card mb-4 border  " style="box-shadow: unset;">
                                    <div class="card-header bg-danger text-start text-white text-uppercase ">
                                        Thông tin sản phẩm
                                    </div>
                                    <div class="card-body">
                                        <%=p.getDesc()%>
                                    </div>
                                </div>
                                <ul class="nav text-center mt-2 ">
                                    <li class="nav-item w-100 bg-danger mb-2 hvr-round-corners">
                                        <a class="nav-link text-white " href="#">
                                            <h6>MUA NGAY</h6>
                                            <span class="font-text">Giao hàng trong 1 giờ hoặc nhận tại
														shop</span>
                                        </a>
                                    </li>

                                    <li class="nav-item bg-primary   card-shop hvr-round-corners d-inline-block mr-auto"
                                        style="width: 49%">
                                        <a class="nav-link text-white p-2 " href="#">
                                            <h6>TRẢ GÓP QUA THẺ</h6>
                                            <span class="font-text">Visa , Master card, JCB</span>
                                        </a>
                                    </li>
                                    <%if (!p.checkPhoneCap(CookieUntil.get("tinh", request)).getStatus().equalsIgnoreCase("tạm ngừng bán")) {%>
                                    <li class="nav-item bg-primary ml-auto  d-inline-block card-shop hvr-round-corners"
                                        style="width: 49%">
                                        <a
                                                class=" <%=p.checkPhoneCap(CookieUntil.get("tinh",request)).getStatus().equalsIgnoreCase("đã hết hàng")?"hethang":"add-cart"%> nav-link text-white p-2  "
                                                val="<%=p.getId()%>"
                                                val1="<%=p.getPhoneCap2(CookieUntil.get("tinh",request)).getCapId()%>"
                                                val2="<%=p.getPhoneColor2().getColorId()%>"
                                        >
                                            <h6>Thêm vào giỏ hàng</h6>
                                            <span class="font-text">Thanh toán sau</span>
                                        </a>
                                    </li>
                                    <%}%>
                                </ul>
                            </div>

                            <!--end col-xl-5-->
                            <div class="col-xl-4 pl-0 bg-white ">
                                <%
                                    if (!p._promots().isEmpty()) {
                                        List<PhonePromot> promotss = p._promots();
                                %>
                                <div class="card border-0 my-4">
                                    <div class="card-header">
                                        <i class="fa fa-clock-o text-danger" aria-hidden="true"></i>
                                        <span class="size">SẢN PHẨM NHẬN GIAO HÀNG TRONG 1 GIỜ</span>
                                    </div>
                                    <div class="mt-2" style="border: 1px dashed #d7d7d7;">
                                        <h5 class="card-title text-white bg-success nav-link size"
                                            style="border: 1px dashed #d7d7d7;">Khuyến mại đặc biệt </h5>
                                        <ul class="nav flex-column">

                                            <%

                                                if (!promotss.isEmpty()) {
                                                    for (PhonePromot pp : promotss
                                                    ) {

                                            %>

                                            <li class="nav-item">
                                                <a class="nav-link active text-dark" href="#">
                                                    <i class="fa fa-circle text-success" aria-hidden="true"></i>
                                                    <span class="font-text"><%=pp._promot().getName()%></span>
                                                </a>


                                            </li>
                                            <%
                                                    }
                                                }
                                            %>

                                        </ul>
                                    </div>

                                </div>
                                <% }%>
                                <%
                                    if (!p._endows().isEmpty()) {
                                        List<PhoneEndow> endows = p._endows();
                                %>
                                <div class="card border-0">
                                    <div class="card-header">
                                        <i class="fa fa-clock-o text-danger" aria-hidden="true"></i>
                                        <span class="size">SẢN PHẨM NHẬN GIAO HÀNG TRONG 1 GIỜ</span>
                                    </div>
                                    <div class="mt-2" style="border: 1px dashed #d7d7d7;">
                                        <h5 class="card-title text-white bg-success nav-link size"
                                            style="border: 1px dashed #d7d7d7;">Khuyến mại thêm</h5>
                                        <ul class="nav flex-column">

                                            <%
                                                if (!endows.isEmpty()) {
                                                    for (int i = 0; i < endows.size(); i++
                                                    ) {

                                            %>

                                            <li class="nav-item">
                                                <div class="form-check">
                                                    <input type="radio" class="form-check-input"
                                                        <%=i==0?"checked":""%>
                                                           id="endow<%=endows.get(i)._endow().getId()%>"
                                                           name="endow">
                                                    <label class="form-check-label"
                                                           for="endow<%=endows.get(i)._endow().getId()%>"><%=endows.get(i)._endow().getName()%>
                                                    </label>
                                                </div>
                                            </li>
                                            <!-- Group of material radios - option 1 -->


                                            <!-- Group of material radios - option 2 -->

                                            <%
                                                    }
                                                }
                                            %>

                                        </ul>
                                    </div>

                                </div>
                                <%}%>

                                <div class="mt-4">
                                    <style>
                                        .my-custom-scrollbar {
                                            position: relative;
                                            height: 200px;
                                            overflow: auto;
                                        }

                                        .table-wrapper-scroll-y {
                                            display: block;
                                        }
                                    </style>

                                    <div class="d-flex justify-content-around ">
                                        <!-- Material input -->
                                        <div class="md-form">
                                            <input type="text" disabled id="form1" class="form-control"
                                                   style="margin: -2px"
                                                   value="<%=TranportUntil.getNameTinhCurrent(CookieUntil.get("tinh",request))%>">
                                        </div>

                                        <select class="mdb-select md-form">
                                            <%

                                                List<Agency> agencies2 = new AgencyDAO().list(" and provinceID=" + CookieUntil.get("tinh", request), Agency.class, null, null, null, null);

                                                if (!agencies2.isEmpty()) {
                                                    for (int i = 0; i < agencies2.size(); i++
                                                    ) {


                                            %>
                                            <option value="<%=agencies2.get(i).getDistrictID()%>"><%=TranportUntil.getNameHuyen(agencies2.get(i).getProvinceID(), agencies2.get(i).getDistrictID())%>
                                            </option>
                                            <% }
                                            }%>
                                        </select>
                                    </div>

                                    <div class="table-wrapper-scroll-y my-custom-scrollbar  ">

                                        <table class="table table-bordered table-striped mb-0">
                                            <thead>
                                            <tr>
                                                <th scope="col">phone</th>
                                                <th scope="col">address</th>
                                            </tr>
                                            </thead>
                                            <tbody>
                                            <%
                                                List<Agency> agencies = p.checkAgency(p.getPhoneCap2(CookieUntil.get("tinh", request)));

                                                if (!agencies.isEmpty()) {
                                                    for (Agency a : agencies
                                                    ) {

                                            %>
                                            <tr>
                                                <th scope="row"><%=a.getPhone()%>
                                                </th>
                                                <td><%=a.getAddress()%>
                                                </td>
                                            </tr>
                                            <%
                                                    }
                                                }
                                            %>
                                            </tbody>
                                        </table>

                                    </div>
                                </div>

                            </div>
                            <!--end col-xl-3-->
                        </div>
                        <!--end row-->
                    </div>
                </div>
            </div>
        </section>
        <!--end details-product-->
        <section class="details-product ">
            <hr/>
            <div data-spy="scroll" data-target="#navbar-example3" data-offset="0">
                <div class="row w-100 mx-auto">
                    <div class="col-xl-8 pl-0">
                        <div class="card mb-4">
                            <div class="card-header red-text r text-center">
                                <h5 class="font-weight-500 my-1">Đánh giá chi
                                    tiết <%=p
                                            .
                                            getPhoneCap2
                                                    (CookieUntil.get("tinh", request)
                                                    )
                                                    .
                                            buildName
                                                    (
                                                    )%>
                                </h5>
                            </div>
                            <div class="card-body" style="overflow: hidden;">
                                <div class="bg-white">
                                    <h4 id="fat" class="bg-white"></h4>
                                    <div class="bg-white">

                                        <div class="evaluate-product">

                                            <h3 class="text-center"></h3>
                                            <div class="">
                                                <h3 class="size-text p-0" style="padding: 25px;">

                                                    <%=p.getDesc()%>

                                                </h3>
                                            </div>
                                            <style>
                                                .information-seeMore img {
                                                    width: 100%;
                                                }
                                            </style>
                                            <div class="info-show mb-4">
                                                <div class="   information-seeMore">

                                                    <%=p
                                                            .
                                                            getContent
                                                                    (
                                                                    )%>
                                                </div>
                                                <div class="text-center mt-4 btn-hide knot">
                                                    <button type="button" class="bg-white size">Rút gọn <i
                                                            class="fa fa-caret-down"
                                                            aria-hidden="true"></i></button>
                                                </div>
                                            </div>
                                            <div class="info-hide mb-4">
                                                <div class="background-seeMore"></div>
                                                <div class="btn-show text-center mt-4 knot">
                                                    <button type="button" class="bg-white size">Xem thêm <i
                                                            class="fa fa-caret-up"
                                                            aria-hidden="true"></i></button>
                                                </div>
                                            </div>
                                        </div>

                                    </div>
                                    <%--                            aaaaaa--%>
                                </div>
                            </div>
                        </div>


                        <div class="card mb-4" id="review">
                            <div class="card-header text-danger text-center">
                                <h5 class="font-weight-500 my-1">Đánh giá & Nhận
                                    xét <%=p
                                            .
                                            getPhoneCap2
                                                    (CookieUntil.get("tinh", request)
                                                    )
                                                    .
                                            buildName
                                                    (
                                                    )%>
                                </h5>
                            </div>
                            <div class="card-body">
                                <div class="bg-white">

                                    <div class="evaluate-people bg-white">
                                        <div class="row w-100 mx-auto">
                                            <div class="col-xl-3">
                                                <div class="card text-center border-0 rounded-0">
                                                    <div class="card-body mt-4">
                                                        <p class="card-text mb-0 size-text" id="avg"><%=avg%>
                                                        </p>
                                                        <ul class="nav justify-content-center" id="star_avg">

                                                            <%
                                                                if
                                                                (
                                                                        avg
                                                                                !=
                                                                                0
                                                                ) {
                                                                    for
                                                                    (
                                                                            int
                                                                            i
                                                                            =
                                                                            1
                                                                            ;
                                                                            i
                                                                                    <=
                                                                                    avg
                                                                            ;
                                                                            i
                                                                                    ++
                                                                    ) {

                                                            %>

                                                            <li class="nav-item">
                                                                <i class="fa-solid fa-star" aria-hidden="true"></i>
                                                            </li>
                                                            <%
                                                                    }
                                                                }
                                                                if
                                                                (
                                                                        avg
                                                                                %
                                                                                2
                                                                                !=
                                                                                0
                                                                                ||
                                                                                avg
                                                                                        %
                                                                                        2
                                                                                        !=
                                                                                        1
                                                                ) {
                                                            %>
                                                            <li class="nav-item">
                                                                <i class="fa-solid fa-star-half-stroke"
                                                                   style="color: #ff7500;"></i>
                                                            </li>
                                                            <%}%>

                                                        </ul>
                                                        <p class="card-text"><small
                                                                class="text-muted" id="count_review"><%=p
                                                                .
                                                                count
                                                                        (
                                                                        )%>
                                                            đánh
                                                            giá
                                                            và nhận xét</small></p>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-xl-5">
                                                <div class="card border-0 rounded-0">
                                                    <div class="card-body">
                                                        <ul class="nav flex-column">

                                                            <%
                                                                for
                                                                (
                                                                        int
                                                                        i
                                                                        =
                                                                        5
                                                                        ;
                                                                        i
                                                                                >=
                                                                                1
                                                                        ;
                                                                        i
                                                                                --
                                                                ) {
                                                            %>
                                                            <li class="nav-item mt-4 position-relative">
                                                                <span class="stars font-text"><%=i%> sao</span>
                                                                <div class="progress">
                                                                    <div id="progress_<%=i%>"
                                                                         class="progress-bar  <%=(i==1)?"bg-danger":""%><%=(i==2)?"bg-warning":""%> <%=(i==3)?"bg-info":""%> <%=(i==4)?"bg-primary":""%> <%=(i==5)?"bg-success":""%> "
                                                                         style="width: <%=(int)(p.avg(i)*100)%>%"
                                                                         aria-valuenow="<%= (int)(p.avg(i)*100)%>"
                                                                         aria-valuemin="0" aria-valuemax="100">
                                                                    </div>
                                                                </div>
                                                                <span class="number-evaluate font-text"
                                                                      id="totalStar_<%=i%>"><%=p
                                                                        .
                                                                        count
                                                                                (
                                                                                        i
                                                                                )%></span>
                                                            </li>

                                                            <%}%>
                                                        </ul>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-xl-4">
                                                <div class="card text-center border-0 rounded-0 mt-4">
                                                    <div class="card-body">
                                                        <p>Bạn đã dùng sản phẩm này?</p>
                                                        <a href="" class="badge badge-danger p-2"
                                                           data-toggle="modal"
                                                           data-target="#modalStarRating">Gửi
                                                            đánh giá của
                                                            bạn</a>

                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        <div class=" my-3 border  p-2">
                                            <span>lọc xem theo: </span>
                                            <!-- Material inline 1 -->
                                            <div class="form-check form-check-inline">
                                                <input type="checkbox" class="form-check-input" name="bought"
                                                       id="buy" value="true">
                                                <label class="form-check-label" for="buy">
                                                    da mua hang</label>
                                            </div>
                                            <div class="form-check form-check-inline">
                                                <input name="star" type="radio" class="form-check-input" value="0"

                                                       id="star-all"
                                                       checked
                                                >
                                                <label class="form-check-label" for="star-all">all
                                                    sao</label>
                                            </div>
                                            <%
                                                for
                                                (
                                                        int
                                                        i
                                                        =
                                                        1
                                                        ;
                                                        i
                                                                <=
                                                                5
                                                        ;
                                                        i
                                                                ++
                                                ) {
                                            %>
                                            <div class="form-check form-check-inline">
                                                <input name="star" type="radio" class="form-check-input"
                                                       value="<%=i%>"
                                                       id="star-<%=i%>"
                                                >
                                                <label class="form-check-label" for="star-<%=i%>"><%=i %>
                                                    sao</label>
                                            </div>
                                            <%}%>


                                        </div>
                                        <div class="modal fade show" id="modalStarRating" tabindex="-1" role="dialog"

                                             aria-labelledby="myModalLabel" aria-modal="true"
                                             style="padding-right: 17px; display: none;">
                                            <div class="modal-dialog" role="document">
                                                <div class="modal-content">

                                                    <form id="form-rating">

                                                        <div class="modal-header text-center pt-1 pb-1">
                                                            <h4 class="modal-title w-100 font-weight-bold text-uppercase">
                                                                Đánh
                                                                giá
                                                                sản phẩm</h4>
                                                            <button type="button" class="close" data-dismiss="modal"
                                                                    aria-label="Close">
                                                                <span aria-hidden="true">×</span>
                                                            </button>
                                                        </div>
                                                        <div class="modal-body mx-3 ">
                                                            <div class="text-center">
                                                                <img class="form_img-prod"
                                                                     src="<%=p.getThumbnail()%>"
                                                                     alt="alt">
                                                                <div class="mt-2">
                                                                    <span class="font-weight-bold"><%=p
                                                                            .
                                                                            getPhoneCap2
                                                                                    (CookieUntil.get("tinh", request)
                                                                                    )
                                                                                    .
                                                                            buildName
                                                                                    (
                                                                                    )%></span>
                                                                </div>
                                                                <div class="group-star">

                                                                    <%
                                                                        for
                                                                        (
                                                                                int
                                                                                i
                                                                                =
                                                                                1
                                                                                ;
                                                                                i
                                                                                        <=
                                                                                        5
                                                                                ;
                                                                                i
                                                                                        ++
                                                                        ) {
                                                                    %>

                                                                    <div class="form-check form-check-inline">
                                                                        <input type="radio" class="form-check-input"
                                                                               id="ratting-<%=i%>"
                                                                               required data-value-type="number"
                                                                               value="<%=i%>"
                                                                               name="star" <%=(i==5)?"checked":""%> >
                                                                        <label class="form-check-label"
                                                                               for="ratting-<%=i%>"><%=i%>
                                                                        </label>
                                                                    </div>
                                                                    <%}%>
                                                                </div>
                                                                <hr>
                                                            </div>
                                                            <div class="md-form  pink-textarea active-pink-textarea mb-5">
                                            													<textarea id="form18"
                                                                                                          name="content"
                                                                                                          class="md-textarea form-control validate mb-0 pb-0"
                                                                                                          required
                                                                                                            pattern="^([\p{L}\s]){1,}[\p{L}]$"
                                                                                                          title="ít nhất 2 từ trở lên"
                                                                                                          style="padding-top: 30px;"
                                                                                                          rows="3"></textarea>
                                                                <label data-error="wrong"
                                                                       data-success="right" for="form18">Cãm nhận của
                                                                    bạn về sản phẩm</label>
                                                            </div>
                                                            <%


                                                                if
                                                                (
                                                                        user
                                                                                ==
                                                                                null
                                                                ) {%>
                                                            <div class="pr-0">
                                                                <div class="md-form col-12 pl-0 pr-0 mb-5">
                                                                    <input id="name-horizontal" type="text" name="name"
                                                                           class="validate form-control m-0" required

                                                                           pattern="^([\p{L}\s]){1,}[\p{L}]$"


                                                                           title="tên phải 2 cụm trở lên">
                                                                    <label id="name-label" class=""
                                                                           data-error="wrong"
                                                                           data-success="right" for="name-horizontal">Nhập
                                                                        họ
                                                                        tên</label>
                                                                </div>
                                                            </div>
                                                            <div class=" pr-0">
                                                                <div class="md-form col-12 pl-0 pr-0 mb-5">
                                                                    <input id="phone-horizontal" type="text"
                                                                           name="phone"
                                                                           class="validate form-control m-0"
                                                                           required pattern="^0\d{9}$"
                                                                           title="số điện thoại phải bắt đầu là 0 và có 10 chữ số">
                                                                    <label id="phone-label" class=""
                                                                           data-error="wrong"
                                                                           data-success="right" for="phone-horizontal">Nhập
                                                                        số
                                                                        điện thoại</label>
                                                                </div>
                                                            </div>
                                                            <div class="md-form  mb-5">
                                                                <input type="email" id="email-horizontal" name="email"
                                                                       class="form-control validate m-0" required>
                                                                <label data-error="Vui lòng kiểm tra lại thông tin"
                                                                       data-success="right" for="email-horizontal">Nhập
                                                                    email</label>
                                                            </div>

                                                            <%}%>
                                                            <div class="g-recaptcha mx-auto text-center "
                                                                 data-sitekey="6LeQZmskAAAAAIuJZWnku_qrQug47ka2h80Kbunl"></div>
                                                            <span id="captcha" style="color:red"/>
                                                        </div>


                                                        <div class="modal-footer d-flex justify-content-center pt-1 pb-1">
                                                            <button type="submit" class="btn btn-danger ">Gửi</button>
                                                        </div>
                                                    </form>
                                                </div>
                                            </div>
                                        </div>

                                        <div class="cmt ">

                                            <div id="commentsList"></div>

                                        </div>

                                        <div class="d-flex justify-content-center align-items-center mt-4">
                                            <nav>
                                                <ul class="pagination pg-red m-0" id="pagination">

                                                </ul>
                                            </nav>
                                        </div>

                                    </div>
                                </div>
                            </div>


                        </div>

                        <div class="card mb-4">
                            <div class="card-header text-danger text-center">
                                <h5 class="font-weight-500 my-1">câu hỏi <%=p
                                        .
                                        getPhoneCap2
                                                (CookieUntil.get("tinh", request)
                                                )
                                                .
                                        buildName
                                                (
                                                )%>
                                </h5>
                            </div>
                            <div class="card-body">
                                <div class="bg-white">
                                    <div class="fb-comments"
                                         data-href="/product.jsp?id=<%=p.getId()%>&capId=<%=p.getPhoneCap2(CookieUntil.get("tinh",request)).getCapId()%>"
                                         data-lazy="true" data-width="800" data-numposts="5"></div>
                                </div>
                            </div>


                        </div>


                    </div>
                    <!--end col-xl-3-->

                    <div class="col-xl-4 pl-0 ">
                        <div class="mb-4">

                            <div class="card ">
                                <div class="card-header red-text  text-center">
                                    <h5 class="font-weight-500 my-1">Thông số kỹ thuật</h5>
                                </div>
                                <div class="card-body">
                                    <div class="bg-white">
                                        <div class="table-wrapper-scroll-y my-custom-scrollbar">

                                            <table class="table table-bordered table-striped mb-0">

                                                <tbody>
                                                <%
                                                    if
                                                    (
                                                            !
                                                                    p
                                                                            .
                                                                            _specs
                                                                                    (
                                                                                    )
                                                                                    .
                                                                            isEmpty
                                                                                    (
                                                                                    )
                                                    ) {
                                                        for
                                                        (
                                                                PhoneSpec
                                                                        ps
                                                                :
                                                                p
                                                                        .
                                                                        _specs
                                                                                (
                                                                                )
                                                        ) {

                                                %>
                                                <tr>
                                                    <th scope="row"><%=ps
                                                            .
                                                            _spec
                                                                    (
                                                                    )
                                                                    .
                                                            getName
                                                                    (
                                                                    )%>
                                                    </th>
                                                    <td><%if (ps._spec().getName().equalsIgnoreCase("RAM")) {%>
                                                        <%=p.getPhoneCap2(CookieUntil.get("tinh", request))._cap().getName() %>
                                                        <%} else {%>
                                                        <%=ps.getValue()%>

                                                        <%}%>
                                                    </td>
                                                </tr>
                                                <%
                                                        }
                                                    }
                                                %>
                                                </tbody>
                                            </table>

                                        </div>

                                    </div>
                                </div>
                                <div class="card-header red-text  text-center">
                                    <a href="" class="hvr-underline-from-center" data-toggle="modal"
                                       data-target="#modalSpecifications">
                                        Xem cấu hình chi tiết</a>
                                </div>
                            </div>
                        </div>
                        <div class="modal fade show" id="modalSpecifications" tabindex="-1" role="dialog">
                            aria-labelledby="myModalLabel" style="display: none;" aria-hidden="true">
                            <div class="modal-dialog" role="document">
                                <div class="modal-content" style="width: 620px;">
                                    <div class="modal-header bg-danger text-white text-center pt-1 pb-1">
                                        <h4 class="modal-title w-100 font-weight-bold text-uppercase">Thông số
                                            kỹ
                                            thuật</h4>
                                        <button type="button" class="close" data-dismiss="modal"
                                                aria-label="Close">
                                            <span aria-hidden="true" class="text-white">×</span>
                                        </button>
                                    </div>
                                    <div class="modal-body p-0">
                                        <div id="carouselSlideImg2" class="carousel slide pointer-event"
                                             style="margin-bottom: 6rem;margin-top: 20px;"
                                             data-ride="carousel">
                                            <div class="carousel-inner" id="carouselSlideImg_inner">

                                                <%
                                                    if
                                                    (
                                                            !
                                                                    ics
                                                                            .
                                                                            isEmpty
                                                                                    (
                                                                                    )
                                                    ) {
                                                        for
                                                        (
                                                                int
                                                                i
                                                                =
                                                                0
                                                                ;
                                                                i
                                                                        <
                                                                        ics
                                                                                .
                                                                                size
                                                                                        (
                                                                                        )
                                                                ;
                                                                i
                                                                        ++
                                                        ) {
                                                %>
                                                <div class="carousel-item text-center <%=i==0?"active":""%> ">
                                                    <img src="<%=ics.get(i).getLink()%>" alt="" class="img-fluid"
                                                         style="width: 300px;height:300px;">
                                                </div>
                                                <%
                                                        }
                                                    }%>

                                            </div>
                                            <a class="carousel-control-prev" href="#carouselSlideImg2" role="button"
                                               data-slide="prev">
                                                <i class="fa-solid fa-circle-chevron-left fa-lg text-black-50"></i>
                                                <span class="sr-only">Previous</span>
                                            </a>
                                            <a class="carousel-control-next" href="#carouselSlideImg2" role="button"
                                               data-slide="next">
                                                <i class="fa-solid fa-circle-chevron-right fa-lg text-black-50"></i>
                                                <span class="sr-only">Next</span>
                                            </a>

                                            <ol id="carouselSlideImg_indicator" class="carousel-indicators m-0   "
                                                style="bottom: -100px !important;">
                                                <%
                                                    if
                                                    (
                                                            !
                                                                    ics
                                                                            .
                                                                            isEmpty
                                                                                    (
                                                                                    )
                                                    ) {
                                                        for
                                                        (
                                                                int
                                                                i
                                                                =
                                                                0
                                                                ;
                                                                i
                                                                        <
                                                                        ics
                                                                                .
                                                                                size
                                                                                        (
                                                                                        )
                                                                ;
                                                                i
                                                                        ++
                                                        ) {
                                                %>
                                                <li data-target="#carouselSlideImg2" data-slide-to="<%=i%>"
                                                    class="w-100 h-100 text-center"<%=(
                                                        i
                                                                ==
                                                                0
                                                )
                                                        ?
                                                        "active"
                                                        :
                                                        ""%>
                                                    style="background-color: transparent;">
                                                    <div class="d-sm-block ">
                                                        <br>
                                                        <img class="object-fit border border-dark rounded"
                                                             style="width: 55px;height: auto;"
                                                             src="<%=ics.get(i).getLink()%>">
                                                    </div>
                                                </li>
                                                <%
                                                        }
                                                    }
                                                %>


                                            </ol>
                                        </div>
                                        <div class="card">

                                            <div class="card-body">
                                                <div class="table-wrapper-scroll-y my-custom-scrollbar">
                                                    <table class="table table-bordered mb-0">

                                                        <tbody>
                                                        <tr>
                                                            <th class="p-2 bg-light">Thông tin hàng hóa
                                                            </th>
                                                        </tr>
                                                        <tr>
                                                            <td class="p-1">
                                                                <div class="row ml-2 mr-2 pt-2 pb-2"
                                                                     style="border-bottom: 1px solid #edeeef;">
                                                                    <div class="col-sm-5 pl-1">
                                                                        Thương hiệu:
                                                                    </div>
                                                                    <div class="col-sm-7"><span
                                                                            style="color: #495057; font-weight:400"> <%=p
                                                                            .
                                                                            _brand
                                                                                    (
                                                                                    )
                                                                                    .
                                                                            getName
                                                                                    (
                                                                                    )%></span>
                                                                    </div>
                                                                </div>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td class="p-1">
                                                                <div class="row ml-2 mr-2 pt-2 pb-2"
                                                                     style="border-bottom: 1px solid #edeeef;">
                                                                    <div class="col-sm-5 pl-1">
                                                                        Xuất xứ:
                                                                    </div>
                                                                    <div class="col-sm-7"><span
                                                                            style="color: #495057; font-weight:400"> <%=p
                                                                            .
                                                                            _brand
                                                                                    (
                                                                                    )
                                                                                    .
                                                                            getCountry
                                                                                    (
                                                                                    )%></span>
                                                                    </div>
                                                                </div>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td class="p-1">
                                                                <div class="row ml-2 mr-2 pt-2 pb-2"
                                                                     style="border-bottom: 1px solid #edeeef;">
                                                                    <div class="col-sm-5 pl-1">
                                                                        Thời gian bảo hành (tháng):
                                                                    </div>
                                                                    <div class="col-sm-7"><span
                                                                            style="color: #495057; font-weight:400"> 12</span>
                                                                    </div>
                                                                </div>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td class="p-1">
                                                                <div class="row ml-2 mr-2 pt-2 pb-2"
                                                                     style="border-bottom: 1px solid #edeeef;">
                                                                    <div class="col-sm-5 pl-1">
                                                                        Hướng dẫn sử dụng:
                                                                    </div>
                                                                    <div class="col-sm-7"><span
                                                                            style="color: #495057; font-weight:400"> Xem trong sách hướng dẫn sử dụng</span>
                                                                    </div>
                                                                </div>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td class="p-1">
                                                                <div class="row ml-2 mr-2 pt-2 pb-2"
                                                                     style="border-bottom: 1px solid #edeeef;">
                                                                    <div class="col-sm-5 pl-1">
                                                                        Hướng dẫn bảo quản:
                                                                    </div>
                                                                    <div class="col-sm-7"><span
                                                                            style="color: #495057; font-weight:400"> Để nơi khô ráo, nhẹ tay, dễ vỡ.</span>
                                                                    </div>
                                                                </div>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <th class="p-2 bg-light">Thiết kế & Trọng lượng
                                                            </th>
                                                        </tr>
                                                        <tr>
                                                            <td class="p-1">
                                                                <div class="row ml-2 mr-2 pt-2 pb-2"
                                                                     style="border-bottom: 1px solid #edeeef;">
                                                                    <div class="col-sm-5 pl-1">
                                                                        Kích thước:
                                                                    </div>
                                                                    <div class="col-sm-7"><span
                                                                            style="color: #495057; font-weight:400"> <%=p
                                                                            .
                                                                            getLength
                                                                                    (
                                                                                    )%>x<%=p
                                                                            .
                                                                            getHeight
                                                                                    (
                                                                                    )%>x<%=p
                                                                            .
                                                                            getWidth
                                                                                    (
                                                                                    )%>cm</span>
                                                                    </div>
                                                                </div>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td class="p-1">
                                                                <div class="row ml-2 mr-2 pt-2 pb-2"
                                                                     style="border-bottom: 1px solid #edeeef;">
                                                                    <div class="col-sm-5 pl-1">
                                                                        Trọng lượng sản phẩm:
                                                                    </div>
                                                                    <div class="col-sm-7"><span
                                                                            style="color: #495057; font-weight:400"><%=p
                                                                            .
                                                                            getWeight
                                                                                    (
                                                                                    )%>g</span>
                                                                    </div>
                                                                </div>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <th class="p-2 bg-light">RAM
                                                            </th>
                                                        </tr>
                                                        <tr>
                                                            <td class="p-1">
                                                                <div class="row ml-2 mr-2 pt-2 pb-2"
                                                                     style="border-bottom: 1px solid #edeeef;">
                                                                    <div class="col-sm-5 pl-1">
                                                                        RAM:
                                                                    </div>
                                                                    <div class="col-sm-7"><span
                                                                            style="color: #495057; font-weight:400"><%=p
                                                                            .
                                                                            getPhoneCap2
                                                                                    (CookieUntil.get("tinh", request)
                                                                                    )
                                                                                    .
                                                                            _cap
                                                                                    (
                                                                                    )
                                                                                    .
                                                                            getName
                                                                                    (
                                                                                    )%></span>
                                                                    </div>
                                                                </div>
                                                            </td>
                                                        </tr>
                                                        <%
                                                            if
                                                            (
                                                                    !
                                                                            p
                                                                                    .
                                                                                    _specTypes
                                                                                            (
                                                                                            )
                                                                                            .
                                                                                    isEmpty
                                                                                            (
                                                                                            )
                                                            ) {
                                                                for
                                                                (
                                                                        SpecType
                                                                                st
                                                                        :
                                                                        p
                                                                                .
                                                                                _specTypes
                                                                                        (
                                                                                        )
                                                                ) {
                                                        %>
                                                        <tr>
                                                            <th class="p-2 bg-light"><%=st
                                                                    .
                                                                    getName
                                                                            (
                                                                            ) %>
                                                            </th>
                                                        </tr>
                                                        <% if
                                                        (
                                                                !
                                                                        p
                                                                                .
                                                                                _specs
                                                                                        (
                                                                                        )
                                                                                        .
                                                                                isEmpty
                                                                                        (
                                                                                        )
                                                        ) {
                                                            for
                                                            (
                                                                    PhoneSpec
                                                                            sp
                                                                    :
                                                                    p
                                                                            .
                                                                            _specs
                                                                                    (
                                                                                    )
                                                            ) {
                                                                if
                                                                (
                                                                        Objects
                                                                                .
                                                                                equals
                                                                                        (
                                                                                                sp
                                                                                                        .
                                                                                                        _spec
                                                                                                                (
                                                                                                                )
                                                                                                                .
                                                                                                        getSpec_typeId
                                                                                                                (
                                                                                                                )
                                                                                                ,
                                                                                                st
                                                                                                        .
                                                                                                        getId
                                                                                                                (
                                                                                                                )
                                                                                        )
                                                                ) {
                                                        %>
                                                        <tr>
                                                            <td class="p-1">
                                                                <div class="row ml-2 mr-2 pt-2 pb-2"
                                                                     style="border-bottom: 1px solid #edeeef;">
                                                                    <div class="col-sm-5 pl-1">

                                                                        <%=sp
                                                                                .
                                                                                _spec
                                                                                        (
                                                                                        )
                                                                                        .
                                                                                getName
                                                                                        (
                                                                                        )%>
                                                                    </div>
                                                                    <div class="col-sm-7"><span
                                                                            style="color: #495057; font-weight:400">  <%if (sp._spec().getName().equalsIgnoreCase("RAM")) {%>
                                                                        <%=p.getPhoneCap2(CookieUntil.get("tinh", request))._cap().getName() %></span>
                                                                        <%} else {%>
                                                                        <%=sp.getValue()%>

                                                                        <%}%>
                                                                    </div>
                                                                </div>
                                                            </td>
                                                        </tr>
                                                        <%}%>
                                                        <%
                                                                }
                                                            }
                                                        %>
                                                        <%
                                                                }
                                                            }
                                                        %>
                                                        <tr>
                                                            <th class="p-2 bg-light">Phụ kiện trong hộp
                                                            </th>
                                                        </tr>
                                                        <tr>
                                                            <td class="p-1">
                                                                <div class="row ml-2 mr-2 pt-2 pb-2"
                                                                     style="border-bottom: 1px solid #edeeef;">
                                                                    <div class="col-sm-5 pl-1">
                                                                        Sách HDSD
                                                                    </div>
                                                                </div>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td class="p-1">
                                                                <div class="row ml-2 mr-2 pt-2 pb-2"
                                                                     style="border-bottom: 1px solid #edeeef;">
                                                                    <div class="col-sm-5 pl-1">
                                                                        Que lấy SIM
                                                                    </div>
                                                                </div>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td class="p-1">
                                                                <div class="row ml-2 mr-2 pt-2 pb-2"
                                                                     style="border-bottom: 1px solid #edeeef;">
                                                                    <div class="col-sm-5 pl-1">
                                                                        Cáp
                                                                    </div>
                                                                </div>
                                                            </td>
                                                        </tr>
                                                        </tbody>
                                                    </table>

                                                </div>
                                            </div>
                                            <%--                                        body--%>
                                        </div>

                                    </div>
                                    <%--bodyj--%>

                                </div>
                            </div>
                        </div>

                        <%
                            Set
                                    <
                                            Brand
                                            >
                                    phoneBrandSet
                                    =
                                    (
                                            Set
                                                    <
                                                            Brand
                                                            >
                                            )
                                            SessionUntil
                                                    .
                                                    get
                                                            (
                                                                    request
                                                                    ,
                                                                    Variable
                                                                            .
                                                                            Global
                                                                                    .
                                                                            HISTORY_BRAND
                                                                                    .
                                                                            toString
                                                                                    (
                                                                                    )
                                                            );
                            Set
                                    <
                                            Model
                                            >
                                    phoneModelSet
                                    =
                                    (
                                            Set
                                                    <
                                                            Model
                                                            >
                                            )
                                            SessionUntil
                                                    .
                                                    get
                                                            (
                                                                    request
                                                                    ,
                                                                    Variable
                                                                            .
                                                                            Global
                                                                                    .
                                                                            HISTORY_MODEL
                                                                                    .
                                                                            toString
                                                                                    (
                                                                                    )
                                                            );
                            if
                            (
                                    phoneBrandSet
                                            !=
                                            null
                            ) {
                                List
                                        <
                                                Brand
                                                >
                                        phoneBrands
                                        =
                                        new
                                                ArrayList
                                                        <
                                                                >
                                                (
                                                        phoneBrandSet
                                                );

                        %>
                        <div class="mb-4">

                            <div class="card ">

                                <div class="card-header red-text  text-center">
                                    <h5 class="font-weight-500 my-1">Các hãng và dòng đã xem</h5>
                                </div>
                                <div class="card-body ">
                                    <div class="mt-4">
                                        <%
                                            if
                                            (
                                                    !
                                                            phoneBrands
                                                                    .
                                                                    isEmpty
                                                                            (
                                                                            )
                                            ) {
                                                for
                                                (
                                                        Brand
                                                                pe
                                                        :
                                                        phoneBrands
                                                ) {

                                        %>
                                        <a href="/phone-filter?brandCheck=<%=pe.getId()%>">
                                            <div class="chip bg-danger  text-white">
                                                <%=pe
                                                        .
                                                        getName
                                                                (
                                                                )%>

                                            </div>
                                        </a>
                                        <%}%>
                                        <% if
                                        (
                                                phoneModelSet
                                                        !=
                                                        null
                                        ) {
                                            List
                                                    <
                                                            Model
                                                            >
                                                    phoneModels
                                                    =
                                                    new
                                                            ArrayList
                                                                    <
                                                                            >
                                                            (
                                                                    phoneModelSet
                                                            );
                                            for
                                            (
                                                    Model
                                                            m
                                                    :
                                                    phoneModels
                                            ) {
                                        %>
                                        <a href="${pageContext.request.contextPath}/phone-filter?modelCheck=<%=m.getId()%>&brandCheck=<%=m._brand().getId()%>">
                                            <div class="chip bg-danger  text-white">
                                                <%=m
                                                        .
                                                        getName
                                                                (
                                                                )%>
                                            </div>
                                        </a>
                                        <%
                                                }
                                            }
                                        %>


                                    </div>

                                </div>
                            </div>
                        </div>

                        <!--end phụ kiện-->
                        <%
                                }
                            }
                        %>
                    </div>
                    <!--end col-xl-9-->
                    <%--    </div>--%>

                    <!--end col-xl-3-->
                </div>
                <%--            </div>--%>
        </section>


        <section class="introduce-products  mb-4 ">


            <div class="row w-100 mx-auto">
                <div class="col-12 p-0">
                    <div class="card">
                        <div class="card-header ">
                            <ul class="nav nav-tabs" id="myTabProduct" style="border:0;" role="tablist">
                                <%

                                    Set
                                            <
                                                    Phone
                                                    >
                                            phoneSet
                                            =
                                            (
                                                    Set
                                                            <
                                                                    Phone
                                                                    >
                                                    )
                                                    SessionUntil
                                                            .
                                                            get
                                                                    (
                                                                            request
                                                                            ,
                                                                            Variable
                                                                                    .
                                                                                    Global
                                                                                            .
                                                                                    HISTORY_PHONE
                                                                                            .
                                                                                    toString
                                                                                            (
                                                                                            )
                                                                    );
                                    if
                                    (
                                            phoneSet
                                                    !=
                                                    null
                                    ) {

                                %>
                                <!--end thông số kĩ thuật-->
                                <li class="nav-item ">
                                    <a class="nav-link active " style="font-size: 15px;"
                                       id="recent-tab"
                                       data-toggle="tab" href="#phone-recent" role="tab"
                                       aria-controls="home"
                                       aria-selected="true">sản phẩm đã xem
                                    </a>
                                </li>
                                <%}%>

                                <%
                                    List
                                            <
                                                    Phone
                                                    >
                                            list
                                            =
                                            new
                                                    PhoneDAO
                                                    (
                                                    )
                                                    .
                                                    list
                                                            (
                                                                    " and brandId = "
                                                                            +
                                                                            p
                                                                                    .
                                                                                    getBrandId
                                                                                            (
                                                                                            )
                                                                            +
                                                                            " and id <>  "
                                                                            +
                                                                            p
                                                                                    .
                                                                                    getId
                                                                                            (
                                                                                            )
                                                                    ,
                                                                    Phone
                                                                            .
                                                                            class
                                                                    ,
                                                                    null
                                                                    ,
                                                                    null
                                                                    ,
                                                                    null
                                                                    ,
                                                                    null
                                                            );

                                    if
                                    (
                                            !
                                                    list
                                                            .
                                                            isEmpty
                                                                    (
                                                                    )
                                    ) {
                                %>
                                <li class="nav-item ">
                                    <a class="nav-link  " style="font-size: 15px;"
                                       id="brand-tab"
                                       data-toggle="tab" href="#phone-brand" role="tab"
                                       aria-controls="home"
                                       aria-selected="true">sản phẩm cùng hãng
                                    </a>
                                </li>
                                <%
                                    }%>
                                <%

                                    if
                                    (
                                            p
                                                    .
                                                    getModelId
                                                            (
                                                            )
                                                    !=
                                                    null
                                    ) {
                                        List
                                                <
                                                        Phone
                                                        >
                                                phonemm
                                                =
                                                new
                                                        PhoneDAO
                                                        (
                                                        )
                                                        .
                                                        list
                                                                (
                                                                        " and modelId = "
                                                                                +
                                                                                p
                                                                                        .
                                                                                        getModelId
                                                                                                (
                                                                                                )
                                                                                +
                                                                                " and id <>  "
                                                                                +
                                                                                p
                                                                                        .
                                                                                        getId
                                                                                                (
                                                                                                )
                                                                        ,
                                                                        Phone
                                                                                .
                                                                                class
                                                                        ,
                                                                        null
                                                                        ,
                                                                        null
                                                                        ,
                                                                        null
                                                                        ,
                                                                        null
                                                                );

                                        if
                                        (
                                                !
                                                        phonemm
                                                                .
                                                                isEmpty
                                                                        (
                                                                        )
                                        ) {
                                %>
                                <li class="nav-item ">
                                    <a class="nav-link %>  " style="font-size: 15px;"
                                       id="model-tab"
                                       data-toggle="tab" href="#phone-model" role="tab"
                                       aria-controls="home"
                                       aria-selected="true">sản phẩm cùng loại
                                    </a>
                                </li>
                                <%
                                        }
                                    }%>

                            </ul>
                        </div>

                        <div class="card-body bg-light bg-gradient ">
                            <div class="tab-content p-0" style="padding: 0 !important;" id="pills-tabContent">
                                <%
                                    if
                                    (
                                            phoneSet
                                                    !=
                                                    null
                                    ) {
                                        List
                                                <
                                                        Phone
                                                        >
                                                phones
                                                =
                                                new
                                                        ArrayList
                                                                <
                                                                        >
                                                        (
                                                                phoneSet
                                                        );
                                %>
                                <div class="tab-pane fade show active" id="phone-recent" role="tabpanel"
                                     aria-labelledby="pills-home-tab">
                                    <div class="owl-carousel owl-theme ">

                                        <%
                                            for
                                            (
                                                    Phone
                                                            phone
                                                    :
                                                    phones
                                            ) {

                                        %>


                                        <div class="item">
                                            <div class="card  ">

                                                <div class="card-body rounded-0" style="padding: 0.75rem;">
                                                    <jsp:include page="../../common/web/card.jsp">
                                                        <jsp:param name="thumbnail" value="<%=phone.getThumbnail() %>"/>
                                                        <jsp:param name="TG0" value="<%=phone.getInstallment() %>"/>
                                                        <jsp:param name="phoneId" value="<%=phone.getId() %>"/>
                                                        <jsp:param name="phoneName"
                                                                   value='<%=phone.phoneCapDefault(CookieUntil.get("tinh",request)).buildName() %>'/>
                                                        <jsp:param name="CPU" value='<%=phone.getSpecValue("CPU") %>'/>
                                                        <jsp:param name="RAM" value='<%=phone.getSpecValue("RAM") %>'/>
                                                        <jsp:param name="priceOrigin"
                                                                   value='<%=FormatMoney.format(phone.phoneCapDefault(CookieUntil.get("tinh",request)).getPriceOr()) %>'/>
                                                        <jsp:param name="sale" value="<%=phone._sale().getValue() %>"/>
                                                        <jsp:param name="priceSale"
                                                                   value='<%=FormatMoney.format(phone.phoneCapDefault(CookieUntil.get("tinh",request)).getPriceSale()) %>'/>
                                                        <jsp:param name="avg" value="<%=phone.getAvgstar() %>"/>
                                                        <jsp:param name="count" value="<%=phone.count() %>"/>
                                                        <jsp:param name="phoneColor"
                                                                   value="<%=phone.phoneColorDefault().getColorId() %>"/>
                                                        <jsp:param name="phoneCap"
                                                                   value='<%=phone.phoneCapDefault(CookieUntil.get("tinh",request)).getCapId() %>'/>
                                                        <jsp:param name="addcart"
                                                                   value='<%=phone.checkPhoneCap(CookieUntil.get("tinh",request)).getStatus().equalsIgnoreCase("đã hết hàng")?"hethang":"add-cart"%>'/>
                                                        <jsp:param name="addwish"
                                                                   value='<%=phone.checkPhoneCap(CookieUntil.get("tinh",request)).getStatus().equalsIgnoreCase("tạm ngừng bán")%>'/>
                                                    </jsp:include>
                                                </div>
                                            </div>

                                        </div>
                                        <%}%>
                                    </div>
                                </div>
                                <%}%>
                                <%
                                    if
                                    (
                                            !
                                                    list
                                                            .
                                                            isEmpty
                                                                    (
                                                                    )
                                    ) {
                                %>

                                <div class="tab-pane fade "
                                     id="phone-brand" style="" role="tabpanel"
                                     aria-labelledby="pills-home-tab">
                                    <div class="owl-carousel owl-theme ">

                                        <%
                                            for
                                            (
                                                    Phone
                                                            phone
                                                    :
                                                    list
                                            ) {

                                        %>


                                        <div class="item">
                                            <div class="card  ">

                                                <div class="card-body rounded-0" style="padding: 0.75rem;">
                                                    <jsp:include page="../../common/web/card.jsp">
                                                        <jsp:param name="thumbnail" value="<%=phone.getThumbnail() %>"/>
                                                        <jsp:param name="TG0" value="<%=phone.getInstallment() %>"/>
                                                        <jsp:param name="phoneId" value="<%=phone.getId() %>"/>
                                                        <jsp:param name="phoneName"
                                                                   value='<%=phone.phoneCapDefault(CookieUntil.get("tinh",request)).buildName() %>'/>
                                                        <jsp:param name="CPU" value='<%=phone.getSpecValue("CPU") %>'/>
                                                        <jsp:param name="RAM" value='<%=phone.getSpecValue("RAM") %>'/>
                                                        <jsp:param name="priceOrigin"
                                                                   value='<%=FormatMoney.format(phone.phoneCapDefault(CookieUntil.get("tinh",request)).getPriceOr()) %>'/>
                                                        <jsp:param name="sale" value="<%=phone._sale().getValue() %>"/>
                                                        <jsp:param name="priceSale"
                                                                   value='<%=FormatMoney.format(phone.phoneCapDefault(CookieUntil.get("tinh",request)).getPriceSale()) %>'/>
                                                        <jsp:param name="avg" value="<%=phone.getAvgstar() %>"/>
                                                        <jsp:param name="count" value="<%=phone.count() %>"/>
                                                        <jsp:param name="phoneColor"
                                                                   value="<%=phone.phoneColorDefault().getColorId() %>"/>
                                                        <jsp:param name="phoneCap"
                                                                   value='<%=phone.phoneCapDefault(CookieUntil.get("tinh",request)).getCapId() %>'/>
                                                        <jsp:param name="addcart"
                                                                   value='<%=phone.checkPhoneCap(CookieUntil.get("tinh",request)).getStatus().equalsIgnoreCase("đã hết hàng")?"hethang":"add-cart"%>'/>
                                                        <jsp:param name="addwish"
                                                                   value='<%=phone.checkPhoneCap(CookieUntil.get("tinh",request)).getStatus().equalsIgnoreCase("tạm ngừng bán")%>'/>
                                                    </jsp:include>
                                                </div>
                                            </div>

                                        </div>
                                        <%}%>
                                    </div>

                                    <div class="text-center my-2 ">
                                        <a href="phone-filter?brandCheck=<%=p.getBrandId()%>"
                                           class="btn btn-danger px-5 text-white hvr-grow btn-md">Xem tất
                                            cả
                                        </a>
                                    </div>
                                </div>
                                <%
                                    }%>
                                <%
                                    if
                                    (
                                            p
                                                    .
                                                    getModelId
                                                            (
                                                            )
                                                    !=
                                                    null
                                    ) {
                                        List
                                                <
                                                        Phone
                                                        >
                                                list2
                                                =
                                                new
                                                        PhoneDAO
                                                        (
                                                        )
                                                        .
                                                        list
                                                                (
                                                                        " and modelId = "
                                                                                +
                                                                                p
                                                                                        .
                                                                                        getModelId
                                                                                                (
                                                                                                )
                                                                                +
                                                                                " and id <>  "
                                                                                +
                                                                                p
                                                                                        .
                                                                                        getId
                                                                                                (
                                                                                                )
                                                                        ,
                                                                        Phone
                                                                                .
                                                                                class
                                                                        ,
                                                                        null
                                                                        ,
                                                                        null
                                                                        ,
                                                                        null
                                                                        ,
                                                                        null
                                                                );
                                        if
                                        (
                                                !
                                                        list2
                                                                .
                                                                isEmpty
                                                                        (
                                                                        )
                                        ) {
                                %>
                                <div class="tab-pane fade %>"
                                     id="phone-model" style="" role="tabpanel"
                                     aria-labelledby="pills-home-tab">
                                    <div class="owl-carousel owl-theme ">

                                        <%
                                            for
                                            (
                                                    Phone
                                                            phone
                                                    :
                                                    list2
                                            ) {

                                        %>


                                        <div class="item">
                                            <div class="card  ">

                                                <div class="card-body rounded-0" style="padding: 0.75rem;">
                                                    <jsp:include page="../../common/web/card.jsp">
                                                        <jsp:param name="thumbnail" value="<%=phone.getThumbnail() %>"/>
                                                        <jsp:param name="TG0" value="<%=phone.getInstallment() %>"/>
                                                        <jsp:param name="phoneId" value="<%=phone.getId() %>"/>
                                                        <jsp:param name="phoneName"
                                                                   value='<%=phone.phoneCapDefault(CookieUntil.get("tinh",request)).buildName() %>'/>
                                                        <jsp:param name="CPU" value='<%=phone.getSpecValue("CPU") %>'/>
                                                        <jsp:param name="RAM" value='<%=phone.getSpecValue("RAM") %>'/>
                                                        <jsp:param name="priceOrigin"
                                                                   value='<%=FormatMoney.format(phone.phoneCapDefault(CookieUntil.get("tinh",request)).getPriceOr()) %>'/>
                                                        <jsp:param name="sale" value="<%=phone._sale().getValue() %>"/>
                                                        <jsp:param name="priceSale"
                                                                   value='<%=FormatMoney.format(phone.phoneCapDefault(CookieUntil.get("tinh",request)).getPriceSale()) %>'/>
                                                        <jsp:param name="avg" value="<%=phone.getAvgstar() %>"/>
                                                        <jsp:param name="count" value="<%=phone.count() %>"/>
                                                        <jsp:param name="phoneColor"
                                                                   value="<%=phone.phoneColorDefault().getColorId() %>"/>
                                                        <jsp:param name="phoneCap"
                                                                   value='<%=phone.phoneCapDefault(CookieUntil.get("tinh",request)).getCapId() %>'/>
                                                        <jsp:param name="addcart"
                                                                   value='<%=phone.checkPhoneCap(CookieUntil.get("tinh",request)).getStatus().equalsIgnoreCase("đã hết hàng")?"hethang":"add-cart"%>'/>
                                                        <jsp:param name="addwish"
                                                                   value='<%=phone.checkPhoneCap(CookieUntil.get("tinh",request)).getStatus().equalsIgnoreCase("tạm ngừng bán")%>'/>
                                                    </jsp:include>
                                                </div>
                                            </div>
                                        </div>
                                        <%}%>
                                    </div>

                                    <div class="text-center my-2 ">
                                        <a href="phone-filter?brandCheck=<%=p.getModelId()%>"
                                           class="btn btn-danger px-5 text-white hvr-grow btn-md">Xem tất
                                            cả
                                        </a>
                                    </div>
                                </div>
                                <%
                                        }
                                    }
                                %>


                            </div>
                        </div>

                        <%--                        asdasd--%>
                    </div>


                    <%--                    jihugh--%>
                </div>
            </div>


        </section>

    </div>

</div>
<!--homeContent-->
<content tag="local_script">
    <script src="https://www.google.com/recaptcha/api.js" async defer></script>


    <script crossorigin="anonymous" type="text/javascript">

        $(document).ready(function () {
            $('.mdb-select').materialSelect();


            buildColorChange($('input[name="colorId"]:checked').val());

            function buildColorChange(color) {
                $('#add-cart').attr('val2', color)
                $('#add-wish').attr('val2', color)
                var size = <%=images.size()%>;
                $("div.loading").show();
                $.ajax({
                    type: 'GET', url: 'image-color/list?colorId=' + color + '&phoneId=<%=p.getId()%>',
                    dataType: 'json',
                }).done(function (responseText) {
                    if (responseText.length > 0) {
                        data = ''
                        data2 = ''
                        data3 = ''
                        data4 = ''
                        $.each(responseText, function (i, ics) {
                            var activeClass = i === 0 ? 'active' : '';
                            var carouselItem = '<div class="carousel-item text-center ' + activeClass + '"><img src="' + ics.link + '" alt="" class="img-fluid" style="width: 300px;height:300px;"></div>';
                            data += carouselItem;
                            var li = '<li data-target="#carouselSlideImg2" data-slide-to="' + i + '" class="w-100 h-100 text-center ' + activeClass + '" style="background-color: transparent;"><div class="d-sm-block "><br><img class="object-fit border border-dark rounded" style="width: 55px;height: auto;" src="' + ics.link + '"></div></li>';
                            data2 += li;
                            data3 += '<div class="carousel-item text-center imagecolor ' + activeClass + '"><img src="' + ics.link + '" alt="" class="img-fluid" style="width: 300px;height:300px;"></div>';
                            data4 += '<li data-target="#carouselSlideImg" data-slide-to="' + (i + size) + '"class="w-100 h-100 text-center imagecolor-cator ' + activeClass + '" style="background-color: transparent;"> <div class="d-sm-block "> <br><img class="object-fit border border-dark rounded"  style="width: 55px;height: auto;" src="' + ics.link + '"> </div></li>'
                        });
                        $('#carouselSlideImg_inner').html("")
                        $('#carouselSlideImg_inner').html(data)
                        $('#carouselSlideImg_indicator').html("")
                        $('#carouselSlideImg_indicator').html(data2)
                        $('.imagecolor').remove();
                        $('.imagecolor-cator').remove();
                        $('#carousel-inner1 .carousel-item').removeClass('active');
                        $('#carousel-cator1 li').removeClass('active');
                        $('#carousel-inner1').append(data3)
                        $('#carousel-cator1').append(data4)
                    } else {
                        $('#carouselSlideImg_inner').html("")
                        $('#carouselSlideImg_indicator').html("")
                        $('.imagecolor').remove();
                        $('.imagecolor-cator').remove();
                        $('#carousel-inner1 .carousel-item').removeClass('active');
                        $('#carousel-cator1 li').removeClass('active');
                        $('#carousel-inner1 .carousel-item').first().addClass('active');
                        $('#carousel-cator1 li').first().addClass('active');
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

            $('input[name="colorId"]').on('change', function (e) {
                buildColorChange($(this).val());
            })
            $('input[name="capId"]').on('change', function (e) {
                window.location.href = '/phone-detail?id=<%=p.getId()%>&capId=' + $(this).val() + '&colorId=' + $('input[name="colorId"]:checked').val();
            })

            function renderComment(comment) {
                const avatar = comment.avatar;
                const name = comment.name;
                const star = comment.star;
                const content = comment.content;
                const createdAt = comment.createdAt;
                const isBuy = comment.isBuy;
                let starsHtml = '';
                for (let i = 1; i <= 5; i++) {
                    if (i <= star) {
                        starsHtml += '<i class="fa-solid fa-star"></i>';
                    } else {
                        starsHtml += '<i class="fa-regular fa-star"></i>';
                    }
                }
                let buyBadgeHtml = '';
                if (isBuy) {
                    buyBadgeHtml = '<div class="alert alert-success alert-xs alert-single alert-no-fill">' +
                        '<div class="label label-xs">' +
                        '<i class="cm-ic-check cm-ic-circle cm-ic-xs m-r-4"></i>' +
                        '<span class="alert-text label-text">Đã mua tại FPTShop</span>' +
                        '</div>' +
                        '</div>';
                }
                return '<div class="d-flex flex-row p-2">' +
                    '<div class="d-flex justify-content-center align-items-center rounded-circle mr-3" style="background-color: #cbd1d6; color: #fff; width: 6%; height: 7%; align-items: center; justify-content: center; display: inline-block;">' +
                    '<span style="font-weight: 500; font-size: 20px; line-height: 47px; margin: 0 auto;">' + avatar + '</span>' +
                    '</div>' +
                    '<div>' +
                    '<h6 class="font-weight-bold">' + name + buyBadgeHtml + '</h6>' +
                    '<p class="text-warning" style="font-size: 12px;">' + starsHtml + '</p>' +
                    '<p>' + content + '</p>' +
                    '<a class="text-light text-weight-500" href="#">' + createdAt + '</a>' +
                    '</div>' +
                    '</div>';
            }

            function repairStar(star) {
                $("div.loading").show();
                $.ajax({
                    type: 'GET', url: "/api/phone/review?star=" + star + "&phoneId=<%=p.getId()%>",
                    dataType: 'json',
                    contentType: 'application/json',
                }).done(function (responseText) {
                    var data = ""
                    $('#avg').text(responseText.avg);
                    $('#count_review').text(responseText.total + ' đánh giá và nhận xét');
                    console.log(parseInt(parseFloat(responseText.avgStar) * 100))
                    $('#progress_' + star).attr('aria-valuenow', parseInt(parseFloat(responseText.avgStar) * 100));
                    $('#progress_' + star).attr('style', "width :" + parseInt(parseFloat(responseText.avgStar) * 100) + "%");
                    // $('#progress_'+star).style.width= parseInt(parseFloat(responseText.avgStar) * 100)+"%"
                    $('#totalStar_' + star).text(responseText.totalStar);
                    $('#tit_review').text(responseText.total + 'Khách hàng đánh giá');
                    for (let i = 1; i < responseText.avg; i++) {
                        data += '<li class="nav-item"><i class="fa-solid fa-star" aria-hidden="true"></i></li>';
                    }
                    if (responseText.avg % 2 !== 0 || responseText.avg % 2 !== 1) {
                        data += '<li class="nav-item"><i class="fa-solid fa-star-half-stroke" style="color: #ff7500;"></i></li>';
                    }
                    $('#star_avg').html("");
                    $('#star_avg').html(data);
                }).fail(function (jqXHR, status, error) {
                    alert('thất bại', 'warning')
                    if (jqXHR.status !== 500) {
                        warningAlert('Lỗi liệu lỗi');
                    } else warningAlert("Xảy ra lỗi. <br/>Vui lòng liên hệ Admin.");
                }).always(function () {
                    $("div.loading").hide();
                });
            }

            $('form#form-rating').on('submit', function (e) {
                e.preventDefault();
                var v = grecaptcha.getResponse();
                if (v.length == 0) {
                    document.getElementById('captcha').innerHTML = "You can't leave Captcha Code empty";
                }
                if (v.length != 0) {
                    var form = $(this);
                    var data = {};
                    data = form.serializeJSON();
                    data['phoneId'] =  <%=p.getId()%>;
                    data['userId'] = <%=user!=null?user.getId():null%>;
                    $("div.loading").show();
                    $.ajax({
                        type: 'POST', url: "/api/review",
                        dataType: 'json',
                        contentType: 'application/json',
                        data: JSON.stringify(data)
                    }).done(function (responseText) {
                        repairStar(responseText.star)
                        repairReview(1)
                        $('#form-rating').hide();
                        $('.modal-backdrop').remove();
                        $('form#form-rating').trigger('reset');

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

            })

            function renderPagination(total, paginationnum) {
                var paginationHtml = ""
                if (total !== 0 && paginationnum !== 1) {
                    paginationHtml += '<li class="page-item">' +
                        '<a class="page-link" aria-label="Previous" val="' + (paginationnum - 1) + '" >' +
                        '<span aria-hidden="true">&laquo;</span>' +
                        '<span class="sr-only">Previous</span>' +
                        '</a>' +
                        '</li>';
                }

                for (let i = 1; i < total + 1; i++) {
                    paginationHtml += '<li class="page-item ' + (paginationnum === i ? 'active' : '') + '">' +
                        '<a class="page-link" val="' + (i) + '" >' +
                        i +
                        '</a>' +
                        '</li>';
                }
                if (total !== 0 && paginationnum !== total) {
                    paginationHtml += '<li class="page-item">' +
                        '<a class="page-link" aria-label="Next" val="' + (paginationnum + 1) + '" >' +
                        '<span aria-hidden="true">&raquo;</span>' +
                        '<span class="sr-only">Next</span>' +
                        '</a>' +
                        '</li>';
                }
                return paginationHtml;
            }

            repairReview(1)

            function repairReview(page) {
                $("div.loading").show();

                $.ajax({
                    type: 'GET', url: "/api/review?page=" + page + "&phoneId=<%=p.getId()%>",
                    dataType: 'json',
                    contentType: 'application/json',
                }).done(function (responseText) {
                    let commentsHtml = "";
                    responseText.data.forEach(function (comment) {
                        commentsHtml += renderComment(comment)
                    });
                    $("#commentsList").html("");
                    $("#commentsList").html(commentsHtml);
                    $('#pagination').html("");
                    $('#pagination').html(renderPagination(responseText.totalPage, responseText.currentPage));

                }).fail(function (jqXHR, status, error) {
                    alert('thất bại', 'warning')
                    if (jqXHR.status !== 500) {
                        warningAlert('Lỗi liệu lỗi');
                    } else warningAlert("Xảy ra lỗi. <br/>Vui lòng liên hệ Admin.");
                }).always(function () {
                    $("div.loading").hide();
                });
            }

            $('#pagination').on('click', 'a.page-link', function (e) {
                e.preventDefault();
                // Your code here
                repairReview(parseInt($(this).attr('val')))
            })

        });
    </script>
</content>
</body>
</html>


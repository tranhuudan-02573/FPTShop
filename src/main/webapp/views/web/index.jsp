<%@ page import="java.util.*" %>
<%@ page import="java.sql.Timestamp" %>
<%@ page import="vn.edu.hcmuaf.fit.helper.format.FormatMoney" %>
<%@ page import="vn.edu.hcmuaf.fit.api.brands.Brand" %>
<%@ page import="vn.edu.hcmuaf.fit.api.models.Model" %>
<%@ page import="vn.edu.hcmuaf.fit.api.phones.Phone" %>
<%@ page import="vn.edu.hcmuaf.fit.api.sales.Sale" %>
<%@ page import="org.joda.time.Period" %>
<%@ page import="org.joda.time.DateTime" %>
<%@ page import="vn.edu.hcmuaf.fit.until.CookieUntil" %>
<%@ page import="vn.edu.hcmuaf.fit.until.SessionUntil" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@include file="/common/taglib.jsp" %>


<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>

</head>
<content tag="local_style">
    <style type="text/css">
        .catetitle h2 {
            text-transform: uppercase;
            font-size: 22px;
            padding: 10px 0px;
            margin: 0;
        }

        .catetitle h2 a {
            color: #2e2e2e;
        }

        .carousel-indicators li {
            opacity: 1 !important;
        }

        .carousel-indicators .active {
            font-weight: bold;
        }

        .carousel-indicators {
            bottom: -0%;
        }

        .owl-nav button {
            background: unset !important;
        }
    </style>
</content>

<body class="">

<div class="homecontent ">
    <div class="container ">
        <section class="homeslider py-5">
            <div class="row row-sm h-100 p-2">
                <div class="col-xl-8 col-lg-8 col-md-7">
                    <div id="carouselExampleIndicators" class="carousel slide" data-ride="carousel">
                        <div class="carousel-inner">
                            <% List<Sale> sales = (List<Sale>) request.getAttribute("saleListCarousel");
                                List<Phone> phones1 = (List<Phone>) request.getAttribute("phones");
                                List<Phone> phones2 = (List<Phone>) request.getAttribute("phones2");
                                List<Phone> phones3 = (List<Phone>) request.getAttribute("phones3");

                            %>
                            <%
                                if (!sales.isEmpty()) {
                                    for (int i = 0; i < sales.size(); i++) { %>
                            <div class="carousel-item <%=(i==0)?"active":""%> ">
                                <a data-caption="<%=sales.get(i).getName()%>" data-fancybox="gallery"
                                   data-src="<%=sales.get(i).getImg()%>">
                                    <img style="max-height: 315px" src="<%= sales.get(i).getImg() %>" alt=""
                                         class="img-fluid w-100">
                                </a>
                            </div>
                            <%
                                    }
                                }
                            %>
                        </div>
                        <a class="carousel-control-prev" href="#carouselExampleIndicators" role="button"
                           data-slide="prev">
                            <i class="fa-solid fa-circle-chevron-left fa-lg" style="font-size: 50px !important;"></i>
                            <span class="sr-only">Previous</span>
                        </a>
                        <a class="carousel-control-next" href="#carouselExampleIndicators" role="button"
                           data-slide="next">
                            <i class="fa-solid fa-circle-chevron-right fa-lg" style="font-size: 50px !important;"></i>
                            <span class="sr-only">Next</span>
                        </a>
                        <ol class="carousel-indicators m-0">

                            <%
                                if (!sales.isEmpty()) {
                                    for (int i = 0; i < sales.size(); i++) { %>
                            <li data-target="#carouselExampleIndicators" data-slide-to="<%=i%>"
                                class=" w-100  text-center <%=(i==0)?"active":""%>" style="height: 0;">
                                <div class="d-block d-sm-block">
                                    <br>
                                    <span><%=sales.get(i).getName()%></span>
                                    <hr class="m-0">
                                </div>
                            </li>
                            <% }
                            }%>
                        </ol>
                    </div>
                </div>
                <div class="col-xl-4 col-lg-4 col-md-5 d-none d-sm-block" style="z-index:-1">
                    <div class="homeslider-right">
                        <a href="#" title=""><img src="/assets/images/anh7.jpg" alt="" class="img-fluid w-100"></a>
                        <a href="#" title=""><img src="/assets/images/anh8.png" alt=""
                                                  class="pt-1 img-fluid w-100"></a>
                        <div class="news pt-1">
                            <div class="d-flex justify-content-between align-items-center"><span
                                    class="text-uppercase fw-bold">news</span> <a href=""
                                                                                  class="text-danger">Xem thêm</a></div>
                            <ul class="list-unstyled m-0">
                                <li class="media justify-content-center align-items-center  pb-1 ">
                                    <div class="bg-white mr-3 h-100">
                                        <img src="/assets/images/anh9.jpg" class="" alt="...">
                                    </div>
                                    <div class="media-body  ">
                                        Đánh giá Galaxy Note 10+: Đẳng cấp “át chủ bài” của Samsung .
                                    </div>
                                </li>
                                <li
                                        class="media justify-content-center align-items-center pt-1 border-top border-danger pb-1">
                                    <img src="/assets/images/anh10.jpg" class="mr-3" alt="...">
                                    <div class="media-body">
                                        Tech Offline: Khám phá siêu phẩm Samsung Galaxy Note 10 | Note 10+ cùng
                                    </div>
                                </li>
                                <li
                                        class="media justify-content-center align-items-center pt-1 border-top border-danger ">
                                    <img src="/assets/images/anh10.jpg" class="mr-3" alt="...">
                                    <div class="media-body">
                                        Tech Offline: Khám phá siêu phẩm Samsung Galaxy Note 10 | Note 10+ cùng
                                    </div>
                                </li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div>
        </section>
        <div class="homeads">
            <a href=""><img src="https://dt9ll72pcjxgj.cloudfront.net/common/Vui tuu truong.png" class="img-fluid w-100"
                            style="height: 150px;"></a>
        </div>
        <section class="my-5 bg-light  ">
            <div class="card-header white-text danger-color text-center">
                <h5 class="mt-2 text-uppercase font-weight-bold">Các hãng hot</h5>
            </div>
            <div class="catebody">
                <div class="row w-100 mx-auto rounded-lg">

                    <c:forEach items="${requestScope.brandList}" var="brand">


                        <a class="border border-white  hvr-glow brand" href="/phone-filter?brandCheck=${brand.id}"

                           style="width:calc(100%/7) ; height: 100%;">
                            <div class="p-2 ">
                                <div class="picture bg-white mb-4 mx-auto " style="position:relative;  justify-content: center; align-items: center;
						border-radius: 50%;
					 width: 120px; height: 120px;">
                                    <img class="mx-auto" src="${brand.logo}" alt=""
                                         style="position: absolute; right: 0; left: 0; top: 40%; object-fit: contain; max-width: 60px; max-height: 60px;">
                                </div>
                                <div class="text-center ">
                                    <h6 class="text-danger text-uppercase ">${brand.name}</h6>
                                </div>
                            </div>
                        </a>

                    </c:forEach>

                </div>
            </div>

        </section>

        <!-- Modal: modalCart -->
        <div class="modal fade" id="modalCart" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel"
             aria-hidden="true">
            <div class="modal-dialog" role="document">
                <div class="modal-content">
                    <!--Header-->
                    <div class="modal-header">
                        <h4 class="modal-title" id="myModalLabel">danh sách yêu thích của bạn</h4>
                        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                            <span aria-hidden="true">×</span>
                        </button>
                    </div>
                    <!--Body-->
                    <div class="modal-body">

                        <table class="table table-hover">
                            <thead>
                            <tr>
                                <th>#</th>
                                <th>tên</th>
                                <th>giá</th>
                                <th>số lượng</th>
                                <th>Remove</th>
                            </tr>
                            </thead>
                            <tbody>
                            <tr>
                                <th scope="row">1</th>
                                <td>iphone 14</td>
                                <td>34000000$</td>
                                <td>2</td>
                                <td><a><i class="fas fa-times"></i></a></td>
                            </tr>

                            <tr class="total">
                                <th scope="row">5</th>
                                <td>Total</td>
                                <td>400$</td>
                                <td></td>
                            </tr>
                            </tbody>
                        </table>

                    </div>
                    <!--Footer-->
                    <div class="modal-footer">
                        <button type="button" class="btn btn-outline-danger" data-dismiss="modal">Close</button>
                        <button class="btn btn-danger">đến</button>
                    </div>
                </div>
            </div>
        </div>
        <!-- Modal: modalCart -->

        <%

            List<Sale> saleList = (List<Sale>) request.getAttribute("saleList");
            if (!saleList.isEmpty()) {
                for (Sale s : saleList
                ) {
                    if (!s._phones().isEmpty()) {
                        System.out.println("da");
        %>

        <section class="my-5 select-event">


            <div class="card">

                <div class="card-body">
                    <div class="title-image pb-4">
                        <div class="text-center d-flex justify-content-between"
                        ><img src="https://cdn2.cellphones.com.vn/x/media/wysiwyg/json-hotsale/HOTSALE.png" alt="title"
                              loading="lazy">
                            <div class="box-countdown ">
                                <p class="title"><%=(new Timestamp(System.currentTimeMillis()).after(s.getStart_at()) && new Timestamp(System.currentTimeMillis()).before(s.getEnd_at())) ? "Kết thúc sau:  " : new Timestamp(System.currentTimeMillis()).before(s.getStart_at()) ? "Sắp sale:  " : new Timestamp(System.currentTimeMillis()).after(s.getEnd_at()) ? "Đã kết thúc được:  " : ""%>
                                </p>
                                <ul class="box-time  m-0 p-0">
                                    <li>
                                        <p class="time <%=new Timestamp(System.currentTimeMillis()).after(s.getEnd_at())?"":"days"%> "><%=s.getPeriod().getDays()%>
                                        </p>
                                        <p class="separate">:</p></li>
                                    <li>
                                        <p class="time <%=new Timestamp(System.currentTimeMillis()).after(s.getEnd_at())?"":"hours"%> "><%=s.getPeriod().getHours()%>
                                        </p>
                                        <p class="separate">:</p></li>
                                    <li>
                                        <p class="time <%=new Timestamp(System.currentTimeMillis()).after(s.getEnd_at())?"":"minutes"%>  "><%=s.getPeriod().getMinutes()%>
                                        </p>
                                        <p class="separate">:</p></li>
                                    <li>
                                        <p class="time <%=new Timestamp(System.currentTimeMillis()).after(s.getEnd_at())?"":"seconds"%> "><%=s.getPeriod().getSeconds()%>
                                        </p>
                                        <p class="separate" style="margin: unset;"></p></li>
                                </ul>
                            </div>
                        </div>

                    </div>
                    <div class="introduce-products">
                        <div class="owl-carousel owl-theme ">

                            <%
                                List<Phone> phones = s._phones();
                                for (Phone phone : phones) {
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

                            <%
                                }
                            %>

                        </div>
                    </div>
                    <div class="text-center mt-2">
                        <a href="/phone-filter?differentCheck=sale"
                           class="btn btn-warning text-uppercase px-5">xem thêm</a>
                    </div>
                </div>
            </div>


        </section>

        <%
                    }
                }
            }
        %>


        <%

            List<Brand> brands = (List<Brand>) request.getAttribute("brandList");
            for (Brand b : brands
            ) {
                if (b._models().size() > 2) {


        %>


        <section class="homecate d-none d-sm-block my-5 section-hot">
            <div class="card">
                <div class="card-header white-text danger-color d-flex justify-content-between align-items-center">

                    <h5 class="mt-2 text-uppercase font-weight-bold">
                        <a href="/phone-filter?brandCheck=<%=b.getId()%>">
                            <%=b
                                    .
                                    getName
                                            (
                                            )%>
                        </a>
                    </h5>

                    <div>
                        <%
                            List<Model> models = b._models();
                            for (Model model : models
                            ) {

                        %>

                        <a href="/phone-filter?modelCheck=<%=model.getId()%>&brandCheck=<%=b.getId()%>"
                           class="btn btn-white text-danger btn-sm m-0 btn-rounded  waves-effect waves-light"><span
                                class="h6"><%=model.getName()%></span></a>
                        <%
                            }
                        %>
                    </div>
                </div>
                <div class="card-body hot-body">
                    <div class="introduce-products">
                        <div class="owl-carousel owl-theme ">

                            <%


                                List<Phone> phones = b._phones();
                                for (Phone phone : phones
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
                </div>

            </div>


        </section>

        <%
                }
            }
        %>

        <section class="my-5 brand">
            <div class="owl-carousel owl-theme my-owl-carousel">
                <a href=""> <img class="owl-lazy border border-danger  rounded" style="border-width: 2px !important;"
                                 data-src="https://cdn2.cellphones.com.vn/690x300,webp,q100/https://dashboard.cellphones.com.vn/storage/uu-dai-tt-hp-1.png"
                                 data-src-retina="https://cdn2.cellphones.com.vn/690x300,webp,q100/https://dashboard.cellphones.com.vn/storage/uu-dai-tt-hp-1.png"
                                 alt=""></a>
                <a href=""> <img class="owl-lazy border border-danger rounded" style="border-width: 2px !important;"
                                 data-src="https://cdn2.cellphones.com.vn/690x300,webp,q100/https://dashboard.cellphones.com.vn/storage/evo-690-300-max_189.png"
                                 data-src-retina="https://cdn2.cellphones.com.vn/690x300,webp,q100/https://dashboard.cellphones.com.vn/storage/evo-690-300-max_189.png"
                                 alt=""></a>
                <a href=""> <img class="owl-lazy border border-danger rounded" style="border-width: 2px !important;"
                                 data-src="https://cdn2.cellphones.com.vn/690x300,webp,q100/https://dashboard.cellphones.com.vn/storage/690x300_uu-dai_JCB.png"
                                 data-src-retina="https://cdn2.cellphones.com.vn/690x300,webp,q100/https://dashboard.cellphones.com.vn/storage/690x300_uu-dai_JCB.png"
                                 alt=""></a>
                <a href=""> <img class="owl-lazy border border-danger rounded" style="border-width: 2px !important;"
                                 data-src="https://cdn2.cellphones.com.vn/690x300,webp,q100/https://dashboard.cellphones.com.vn/storage/ban-viet-690-300-max.png"
                                 data-src-retina="https://cdn2.cellphones.com.vn/690x300,webp,q100/https://dashboard.cellphones.com.vn/storage/ban-viet-690-300-max.png"
                                 alt=""></a>


            </div>

        </section>


        <!--end homeaccessories-->


        <!--end card-mobile-->
    </div>
</div>

<content tag="local_script">
    <script>// Material Select Initialization

    $(document).ready(function () {


        $('.my-owl-carousel').owlCarousel({
            items: 3,
            lazyLoad: true,
            loop: true,
            margin: 10,
            autoplay: true,
            autoplayTimeout: 3000,
            autoplayHoverPause: true,
            nav: true,
            dots: false,
            navText: ["<i class='fa-solid fa-circle-chevron-left fa-lg' style='font-size:40px'></i>", "<i class='fa-solid fa-circle-chevron-right fa-lg' style='font-size:40px'></i>"],
        });

    })

    function updateTimeSale2() {
        const cD = $('.box-time li .days');
        const cH = $('.box-time li .hours');
        const cM = $('.box-time li .minutes');
        const cS = $('.box-time li .seconds');
        for (let i = 0; i < cD.length; i++) {
            console.log(cD[i])
            let d = parseInt($(cD[i]).text().trim());
            let h = parseInt($(cH[i]).text().trim());
            let m = parseInt($(cM[i]).text().trim());
            let s = parseInt($(cS[i]).text().trim());


            s -= 1;

            if (s < 0) {
                s = 59;
                m -= 1;
            }

            if (m < 0) {
                m = 59;
                h -= 1;
            }

            if (h < 0) {
                h = 23;
                d -= 1;
            }

            $(cS[i]).text(s);
            $(cM[i]).text(m);
            $(cH[i]).text(h);

            if (d >= 0) {
                $(cD[i]).text(d);
            }
        }


        // Gọi lại hàm này sau 1 giây
        setTimeout(updateTimeSale2, 1000);
    }

    // Bắt đầu đếm ngược
    updateTimeSale2();
    </script>

</content>


</body>

</html>
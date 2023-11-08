<%@ page import="java.util.Objects" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="/common/taglib.jsp" %>
<div class=" d-block overflow-hidden   ">
    <style>
        p {
            margin: 0;

        }

        .quote::before {
            content: '●';
            margin-right: 2px;
            left: 0;
            top: 0;
            color: #333;
            font-size: 10px;
        }

    </style>
    <div class="d-flex flex-column align-items-strech w-100  ">

        <div class=" align-self-start" style="height:18px">

            <%
                if (!Objects.equals(request.getParameter("TG0"), "false")) {
            %>

            <span class="badge badge-danger mr-1">Trả góp 0%</span>
            <%}%>

        </div>

        <a href="${pageContext.request.contextPath}/phone-detail?id=<%=request.getParameter("phoneId")%> "
           class="text-dark align-self-stretch" style="height: <%=request.getParameter("specList")!=null?525:375%>px;">
            <div class=" cart-content  h-100">
                <div class="my-2 d-block overflow-hidden item hvr-float ">
                    <img class="object-cover mw-100 "
                         src="<%=request.getParameter("thumbnail")%>" alt="">
                </div>
                <h3 class=" product-title overflow-hidden   mb-1 " style="display: -webkit-box;
-webkit-box-orient: vertical;
-webkit-line-clamp: 2;font-size: 14px;">
                    <%=request.getParameter("phoneName")%>
                </h3>

                <div class="mb-1">

                            <span class="mr-2 badge blue-grey mb-1 material-tooltip-email" data-toggle="tooltip"
                                  data-placement="top"
                                  title="CPU">
                                <i class="fa-solid fa-microchip mr-1"></i>
                                                                                   <%=request.getParameter("CPU")%>
                                                                            </span>
                    <span class="mr-2 badge blue-grey mb-1 material-tooltip-email" data-toggle="tooltip"
                          data-placement="top"
                          title="RAM">
                        <i class="fa-solid fa-memory mr-1 me-1"></i>
                                                                                   <%=request.getParameter("RAM")%>
                                                                            </span>
                </div>
                <div class="mb-1">
                    <i class=" d-inline-block text-decoration-line-through price-old"
                       style="text-decoration: line-through">
                        <%=request.getParameter("priceOrigin")%>
                    </i>
                    <span class="badge badge-default peach-gradient">-<%=request.getParameter("sale")%>%</span>
                    <b class="d-inline-block price-new "></b>
                </div>
                <strong class="fw-bold d-block mb-1 text-danger"><%=request.getParameter("priceSale")%>
                </strong>

                <div class=" mb-1 d-flex flex-end">
                    <p class=" text-warning "
                       style="font-size: 12px;">

                        <%
                            double avg = Double.parseDouble(request.getParameter("avg"));
                            for (int i = 1; i <= 5; i++) {
                                if (i <= avg) {
                        %>
                        <i class=" fa-solid fa-star "></i>
                        <%
                        } else if (Math.ceil(avg) != Math.floor(avg)) {
                            avg = Math.ceil(avg);
                        %>
                        <i class="fa-solid fa-star-half-stroke "></i>
                        <%
                        } else {
                        %>
                        <i class=" fa-regular fa-star"></i>
                        <%
                                }
                            }
                        %>
                    </p>
                    <p class="ms-1 fw-light d-inline-block align-middle "
                       style="font-size: 12px;"><%=request.getParameter("count")%>
                    </p>
                </div>
                <%if (request.getParameter("specList") != null) {%>
                <div class="mt-2 text-ellipsis overflow-hidden text-break  d-none d-sm-block"
                     style="font-size:12px ;">

                    <p
                            class="d-flex quote  text-ellipsis overflow-hidden text-break">
                        chip
                        : <%=request.getParameter("CPU")%>

                    </p>
                    <p
                            class="d-flex quote  text-ellipsis overflow-hidden text-break">
                        màn hình
                        : <%=request.getParameter("screen")%>

                    </p>
                    <p
                            class="d-flex quote  text-ellipsis overflow-hidden text-break">
                        Ram
                        : <%=request.getParameter("RAM")%>

                    </p>
                    <p
                            class="d-flex quote  text-ellipsis overflow-hidden text-break">
                        bộ nhớ
                        : <%=request.getParameter("cap")%>

                    </p>
                    <p
                            class="d-flex quote  text-ellipsis overflow-hidden text-break">
                        pin
                        : <%=request.getParameter("pin")%>

                    </p>
                </div>
                <%}%>
            </div>
        </a>

        <div class="mt-4  d-flex justify-content-between ">
            <%if (!Boolean.parseBoolean(request.getParameter("addwish"))) {%>
            <a val="<%=request.getParameter("phoneId")%>" val2="<%=request.getParameter("phoneColor")%>"
               data-toggle="tooltip" data-placement="top"
               title="Thêm vào giỏ hàng" val1="<%=request.getParameter("phoneCap")%>"
               class="<%=request.getParameter("addcart")%> d-block material-tooltip-email align-middle"
               style="font-size:14px ;">
                <i class="fa-regular fa-square-plus fa-sm"></i> giỏ hàng
            </a>

            <a val="<%=request.getParameter("phoneId")%>" val2="<%=request.getParameter("phoneColor")%>"
               val1="<%=request.getParameter("phoneCap")%>"
               toggle="tooltip" data-placement="top"
               title="Thêm vào yêu thích" class="add-wish material-tooltip-email d-block  align-middle"
               style="font-size:14px ;">
                <i class="fa-regular fa-heart fa-sm"></i> yêu thích
            </a>
            <%}%>
        </div>

    </div>
</div>

<content tag="local_cart">

    <%@include file="/common/web/apicart.jsp" %>


</content>

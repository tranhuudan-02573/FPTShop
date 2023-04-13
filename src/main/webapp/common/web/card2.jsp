<%@ page import="vn.edu.hcmuaf.fit.model.phone.PhonePromot" %>
<%@ page import="vn.edu.hcmuaf.fit.model.phone.PhoneSpec" %><%--
  Created by IntelliJ IDEA.
  User: dell
  Date: 4/7/2023
  Time: 10:38 PM
  To change this template use File | Settings | File Templates.
--%>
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
                    if (request.getParameter("TG0") != "false") {
                %>

                <span class="badge badge-danger mr-1">Trả góp 0%</span>
                <%}%>

            </div>

            <a href="${pageContext.request.contextPath}/phone-detail?id=<%=request.getParameter("phoneId")%>&page=1&page2=1 "
               class="text-dark align-self-stretch" style="height: 375px;">
                <div class=" cart-content  h-100">
                    <div class="my-2 d-block overflow-hidden item hvr-float ">
                        <img class="object-cover mw-100 "
                             src="<%=request.getParameter("thumbnail")%>" alt="">
                    </div>
                    <h3 class=" product-title overflow-hidden   mb-1 " style="display: -webkit-box;
-webkit-box-orient: vertical;
-webkit-line-clamp: 2;font-size: 14px;">
                        <%=request.getParameter("phoneName")%>>
                    </h3>

                    <div class="mb-1">

                            <span class="mr-2 badge badge-light mb-1">
                                                                                   <%=request.getParameter("CPU")%>
                                                                            </span>
                        <span class="mr-2 badge badge-light mb-1">
                                                                                   <%=request.getParameter("RAM")%>
                                                                            </span>
                    </div>
                    <div class="mb-1">
                        <i class=" d-inline-block text-decoration-line-through price-old"
                           style="text-decoration: line-through">
                            <%=request.getParameter("priceOrigin")%>đ</i>
                        <span class="badge badge-default peach-gradient">-<%=request.getParameter("sale")%>%</span>
                        <b class="d-inline-block price-new "></b>
                    </div>
                    <strong class="fw-bold d-block mb-1 text-danger"><%=request.getParameter("priceSale")%>
                        đ</strong>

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
                    <%if(request.getParameter(""))%>
                    <div class="mt-2 text-ellipsis overflow-hidden text-break  d-none d-sm-block"
                         style="font-size:12px ;">
                        <%
                            for
                            (
                                    PhoneSpec
                                            ps
                                    :
                                    phone
                                            .
                                            _specs
                                                    (
                                                    )
                            ) {


                        %>
                        <p
                                class="d-flex quote  text-ellipsis overflow-hidden text-break">
                            <%=ps
                                    .
                                    _spec
                                            (
                                            )
                                            .
                                    getName
                                            (
                                            ) %>
                            : <%=ps
                                .
                                getValue
                                        (
                                        ) %>

                        </p>
                        <%}%>
                    </div>
                </div>
            </a>
            <div class="mt-2  d-flex justify-content-between ">
                <a  val="<%=request.getParameter("phoneId")%>" val2="<%=request.getParameter("phoneColor")%>"
                    class=" add-cart d-block  align-middle" style="font-size:14px ;">
                    <i class="fa-regular fa-square-plus fa-sm"></i> cart
                </a>

                <a  val="<%=request.getParameter("phoneId")%>" val2="<%=request.getParameter("phoneColor")%>"
                    val1="<%=request.getParameter("phoneCap")%>"
                    class="add-wish d-block  align-middle" style="font-size:14px ;">
                    <i class="fa-regular fa-heart fa-sm"></i> yêu thích
                </a>
            </div>
        </div>
    </div>

<content tag="local_cart">

    <script>

        $('a.add-wish').click(function (e) {
            e.preventDefault();
            // Your code here
            data = {
                phoneId: parseInt($(this).attr('val')),
                colorId: parseInt($(this).attr('val2')),
                capId: parseInt($(this).attr('val1')),
                quantity: 1,
                isSave: true

            }
            console.log(data)
            add(data, "/api/cart");
        })
    </script>


</content>

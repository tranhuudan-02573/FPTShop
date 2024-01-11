<%@ page import="vn.edu.hcmuaf.fit.api.users.User" %>
<%@ page import="vn.edu.hcmuaf.fit.api.orders.Order" %>
<%@ page import="java.util.List" %>
<%@ page import="vn.edu.hcmuaf.fit.api.orderDetail.OrderDetail" %>
<%@ page import="vn.edu.hcmuaf.fit.helper.format.FormatTime" %>
<%@ page import="vn.edu.hcmuaf.fit.api.cartItems.Carts" %>
<%@ page import="vn.edu.hcmuaf.fit.api.cartItems.CartItem" %>
<%@ page import="vn.edu.hcmuaf.fit.constant.Variable" %>
<%@ page import="vn.edu.hcmuaf.fit.helper.format.FormatMoney" %>
<%@ page import="vn.edu.hcmuaf.fit.api.phones.Phone" %>
<%@ page import="vn.edu.hcmuaf.fit.api.phoneCap.PhoneCap" %>
<%@ page import="vn.edu.hcmuaf.fit.api.phoneColor.PhoneColor" %>
<%@ page import="vn.edu.hcmuaf.fit.api.historyLogin.HistoryLogin" %>
<%@ page import="java.sql.Timestamp" %>
<%@ page import="vn.edu.hcmuaf.fit.until.SessionUntil" %>
<%@ page import="java.util.Map" %>
<%@ page import="vn.edu.hcmuaf.fit.until.TranportUntil" %>
<%@ page import="java.net.URISyntaxException" %>
<%@ page import="vn.edu.hcmuaf.fit.until.CookieUntil" %>
<%@ page import="vn.edu.hcmuaf.fit.api.transport.TransportModel" %>
<%@ page import="vn.edu.hcmuaf.fit.api.transport.TransportDAO" %>
<%@ page import="vn.edu.hcmuaf.fit.api.cer.Certificate" %>
<%@ page import="java.util.Optional" %>
<%@ page import="vn.edu.hcmuaf.fit.api.cer.CerDAO" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="vn.edu.hcmuaf.fit.api.bills.Bill" %>
<%@ page import="vn.edu.hcmuaf.fit.api.bills.BillDAO" %>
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
        Map<String, String> stringStringMap = (Map<String, String>) SessionUntil.get(request, "stringStringMap");

        List<String> errors = (List<String>) request.getAttribute("errors");

        List<String> errors2 = (List<String>) SessionUntil.get(request, "errors2");

        List<String> errors3 = (List<String>) SessionUntil.get(request, "errors3");
        List<String> errors4 = (List<String>) SessionUntil.get(request, "errors4");
        List<String> errors7 = (List<String>) SessionUntil.get(request, "errors7");
        List<String> errors8 = (List<String>) SessionUntil.get(request, "errors8");

        List<String> errors9 = (List<String>) SessionUntil.get(request, "errors9");
        List<String> errors5 = (List<String>) SessionUntil.get(request, "errors5");
        User user = (User) session.getAttribute(Variable.Global.USER.toString());
        Carts carts = (Carts) session.getAttribute(Variable.Global.CART.toString());

        String pass = (String) SessionUntil.get(request, "password");
        String log = (String) SessionUntil.get(request, "log");

        String name = (String) request.getAttribute("name");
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
    <% if (stringStringMap != null) { %>
    <div class="modal fade" id="viewDetail_cer" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel2"
         aria-hidden="true">
        <div class="modal-dialog-scrollable modal-dialog modal-lg" role="document">
            <div class="modal-content">
                <!--Header-->
                <div class="modal-header">
                    <h4 class="modal-title">thông tin chi tiết cer</h4>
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
                        <% List<String> skey = new ArrayList<>(stringStringMap.keySet());
                            for (String s : skey) {
                        %>
                        <tr>
                            <th><%= s%>
                            </th>
                            <td class="font-weight-normal align-left-10  "><%=stringStringMap.get(s)%>
                            </td>
                        </tr>
                        <%
                            }
                        %>
                        </tbody>
                    </table>

                </div>
                <!--Footer-->
                <div class="modal-footer">
                    <a href="" class="btn btn-danger text-uppercase" data-dismiss="modal">đóng</a>
                </div>
            </div>
        </div>
    </div>
    <%}%>
    <div class="modal fade" id="viewDetail_cerBill" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel2"
         aria-hidden="true">
        <div class="modal-dialog-scrollable modal-dialog modal-lg" role="document">
            <div class="modal-content">
                <!--Header-->
                <div class="modal-header">
                    <h4 class="modal-title">thông tin chi tiết cer</h4>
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
                            <th>C</th>
                            <td class="font-weight-normal align-left-10 detail-c"></td>
                        </tr>
                        <tr>
                            <th>Before</th>
                            <td class="font-weight-normal align-left-10 detail-before"></td>
                        </tr>
                        <tr>
                            <th>OU</th>
                            <td class="font-weight-normal align-left-10 detail-ou"></td>
                        </tr>
                        <tr>
                            <th>Issuer DN</th>
                            <td class="font-weight-normal align-left-10 detail-issuerDN"></td>
                        </tr>
                        <tr>
                            <th>Name</th>
                            <td class="font-weight-normal align-left-10 detail-name"></td>
                        </tr>
                        <tr>
                            <th>Revision</th>
                            <td class="font-weight-normal align-left-10 detail-revision"></td>
                        </tr>
                        <tr>
                            <th>Seri</th>
                            <td class="font-weight-normal align-left-10 detail-seri"></td>
                        </tr>
                        <tr>
                            <th>Signature Covers Whole Document</th>
                            <td class="font-weight-normal align-left-10 detail-signatureCoversWholeDocument"></td>
                        </tr>
                        <tr>
                            <th>Signature Integrity And Authenticity</th>
                            <td class="font-weight-normal align-left-10 detail-signatureIntegrityAndAuthenticity"></td>
                        </tr>
                        <tr>
                            <th>Subject Alternative Names</th>
                            <td class="font-weight-normal align-left-10 detail-subjectAlternativeNames"></td>
                        </tr>
                        <tr>
                            <th>Subject DN</th>
                            <td class="font-weight-normal align-left-10 detail-subjectDN"></td>
                        </tr>
                        <tr>
                            <th>Version</th>
                            <td class="font-weight-normal align-left-10 detail-version"></td>
                        </tr>
                        <!-- Add more rows for other fields -->

                        </tbody>
                    </table>

                </div>
                <!--Footer-->
                <div class="modal-footer">
                    <a href="" class="btn btn-danger text-uppercase" data-dismiss="modal">đóng</a>
                </div>
            </div>
        </div>
    </div>
    <div class="modal fade" id="viewDetail_cerPass" tabindex="-1" role="dialog" aria-labelledby="myModalLabel"
         aria-hidden="true">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <form action="/view-cer" method="post">
                    <div class="modal-header text-center">
                        <h4 class="modal-title w-100 font-weight-bold text-uppercase ">nhập password cer</h4>
                        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                            <span aria-hidden="true">&times;</span>
                        </button>
                    </div>
                    <div class="modal-body mx-3">
                        <%
                            if (errors7 != null && !errors7.isEmpty()) { %>
                        <div class="alert alert-warning alert-dismissible fade show" role="alert">
                            <% for (String error : errors7) { %> <strong><%= error %>
                        </strong> <br> <% } %>
                            <button type="button" class="close" data-dismiss="alert" aria-label="Close">
                                <span aria-hidden="true">&times;</span>
                            </button>
                        </div>
                        <%
                                SessionUntil.delItem(request, "errors7");
                            }

                        %>
                        <input type="hidden" name="viewcer-id" id="viewcer-id"/>
                        <div class="md-form mb-5">
                            <i class="fas fa-envelope prefix grey-text text-danger"></i>
                            <input type="password" id="pass-cer" required minlength="6"
                                   title="Password must be at least 6 character"
                                   name="pass-cer" class="form-control validate">
                            <label data-error="wrong" data-success="right" for="pass-cer">Mật khẩu cer</label>
                        </div>
                    </div>
                    <div class="modal-footer d-flex justify-content-between">
                        <button type="submit"
                                class="btn btn-danger waves-effect ">xem
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>
    <div class="modal fade" id="download_cerPass" tabindex="-1" role="dialog" aria-labelledby="myModalLabel"
         aria-hidden="true">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <form action="/download-csr" method="post">
                    <div class="modal-header text-center">
                        <h4 class="modal-title w-100 font-weight-bold text-uppercase ">nhập password cer</h4>
                        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                            <span aria-hidden="true">&times;</span>
                        </button>
                    </div>
                    <div class="modal-body mx-3">
                        <%
                            if (errors9 != null && !errors9.isEmpty()) { %>
                        <div class="alert alert-warning alert-dismissible fade show" role="alert">
                            <% for (String error : errors9) { %> <strong><%= error %>
                        </strong> <br> <% } %>
                            <button type="button" class="close" data-dismiss="alert" aria-label="Close">
                                <span aria-hidden="true">&times;</span>
                            </button>
                        </div>
                        <%
                                SessionUntil.delItem(request, "errors9");
                            }

                        %>
                        <div class="md-form mb-5">
                            <i class="fas fa-envelope prefix grey-text text-danger"></i>
                            <input type="password" id="password-cer-download" required minlength="6"
                                   title="Password must be at least 6 character"
                                   name="password-cer-download" class="form-control validate">
                            <label data-error="wrong" data-success="right" for="password-cer-download">Mật khẩu
                                cer</label>
                        </div>
                    </div>
                    <input type="hidden" name="download-cer-id" id="download-cer-id"/>

                    <div class="modal-footer d-flex justify-content-between">
                        <button type="submit"
                                class="btn btn-danger waves-effect ">Down
                        </button>
                    </div>
                </form>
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
    <div class="modal fade" id="modal_create_cer" tabindex="-1" role="dialog" aria-labelledby="myModalLabel2"
         aria-hidden="true">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <form action="<%=request.getContextPath() %>/create-cer" method="post"
                      onsubmit="return checkPasswordMatch()">
                    <div class="modal-header text-center">
                        <h4 class="modal-title w-100 font-weight-bold text-uppercase ">tạo certificate</h4>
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
                        <div class="md-form mb-5">
                            <i class="fas fa-lock prefix grey-text text-danger"></i>
                            <input type="password" id="password_cer" name="passKeyStore" required
                                   minlength="6"
                                   title="Password must be at least 6 character"
                                   class="form-control validate">
                            <label data-error="wrong" data-success="right" for="password">Mật khẩu certificate</label>
                        </div>

                        <div class="md-form mb-4">
                            <i class="fas fa-repeat prefix grey-text text-danger"></i>
                            <input type="password" id="repassword_cer" name="repass-new" required
                                   minlength="6"
                                   title="Password must be at least 6 character"
                                   onblur="checkPasswordMatch2()" class="form-control validate">
                            <label data-error="Mật khẩu nhập lại không chính xác" data-success="right" for="repassword">Nhập
                                lại mật khẩu </label>
                        </div>
                        <div class="md-form mb-5">
                            <i class="fas fa-user prefix text-danger"></i>
                            <input type="text" id="name_cer" name="CN" class="form-control validate "
                                   value="<%=(name!=null)?name:""%>" required
                            >
                            <label data-error="wrong" data-success="right" for="name">Common name</label>
                        </div>
                        <div class="md-form mb-5">
                            <i class="fas fa-globe prefix text-danger"></i>
                            <input type="text" id="organization_name" name="OU"
                                   class="form-control validate "

                                   value="<%=(name!=null)?name:""%>" required
                            >
                            <label data-error="wrong" data-success="right" for="name">organization name</label>
                        </div>
                        <div class="md-form mb-5">
                            <i class="fas fa-street-view prefix text-danger"></i>
                            <input type="text" id="organization_unit" name="O"
                                   class="form-control validate "

                                   value="<%=(name!=null)?name:""%>" required
                            >
                            <label data-error="wrong" data-success="right" for="name">organization unit</label>
                        </div>
                        <div class="md-form mb-5">
                            <i class="fas fa-earth-americas prefix text-danger"></i>
                            <input type="text" id="country" name="L"
                                   class="form-control validate "

                                   value="<%=(name!=null)?name:""%>" required
                            >
                            <label data-error="wrong" data-success="right" for="name">country</label>

                        </div>
                        <div class="md-form mb-5">
                            <i class="fas fa-building-circle-arrow-right prefix text-danger"></i>
                            <input type="text" id="state" name="S"
                                   class="form-control validate "

                                   value="<%=(name!=null)?name:""%>" required
                            >
                            <label data-error="wrong" data-success="right" for="name">state</label>
                        </div>
                        <div class="md-form mb-5">
                            <i class="fas fa-map-location-dot prefix text-danger"></i>
                            <input type="text" id="locality" name="C"
                                   class="form-control validate "

                                   value="<%=(name!=null)?name:""%>" required
                            >
                            <label data-error="wrong" data-success="right" for="name">locality</label>
                        </div>
                    </div>
                    <div class="modal-footer d-flex justify-content-center">
                        <button type="submit"
                                class="btn btn-danger waves-effect ">Tạo
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>
    <div class="modal fade" id="modal_import_cer" tabindex="-1" role="dialog"
         aria-hidden="true">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <form action="<%=request.getContextPath() %>/import-cer" method="post" enctype="multipart/form-data">

                    <div class="modal-header text-center">
                        <h4 class="modal-title w-100 font-weight-bold text-uppercase ">import certificate</h4>
                        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                            <span aria-hidden="true">&times;</span>
                        </button>
                    </div>
                    <div class="modal-body mx-3">
                        <div class="md-form mb-5">
                            <i class="fas fa-lock prefix grey-text text-danger"></i>
                            <input type="password" id="import-pass-cer" name="import-pass-cer" required
                                   minlength="6"
                                   title="Password must be at least 6 character"
                                   class="form-control validate">
                            <label data-error="wrong" data-success="right" for="password">Mật khẩu certificate</label>
                        </div>
                        <div class="md-form mb-5">
                            <i class="fas fa-map-location-dot prefix text-danger"></i>
                            <div class="md-form mb-4">
                                <i class="fas fa-file-upload prefix grey-text text-danger"></i>
                                <input type="file" id="file_cer" name="file_cer" required
                                       class="form-control validate" accept=".jks">
                            </div>
                        </div>
                    </div>
                    <div class="modal-footer d-flex justify-content-center">
                        <button type="submit"
                                class="btn btn-danger waves-effect ">Tạo
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>
    <div class="modal fade" id="modal_import_bill_signed" tabindex="-1" role="dialog"
         aria-hidden="true">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <form action="<%=request.getContextPath() %>/import-bill-signed" method="post"
                      enctype="multipart/form-data">

                    <div class="modal-header text-center">
                        <h4 class="modal-title w-100 font-weight-bold text-uppercase ">import bill signed</h4>
                        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                            <span aria-hidden="true">&times;</span>
                        </button>
                    </div>
                    <div class="modal-body mx-3">
                        <input type="hidden" name="import_bill_signed_id" id="import_bill_signed_id">
                        <div class="md-form mb-5">
                            <i class="fas fa-map-location-dot prefix text-danger"></i>
                            <div class="md-form mb-4">
                                <i class="fas fa-file-upload prefix grey-text text-danger"></i>
                                <input type="file" id="import_bill_signed_file" name="import_bill_signed_file" required
                                       class="form-control validate" accept=".pdf">
                            </div>
                        </div>
                    </div>
                    <div class="modal-footer d-flex justify-content-center">
                        <button type="submit"
                                class="btn btn-danger waves-effect ">import
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>


    <div class="modal fade" id="viewDetail" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel"
         aria-hidden="true">
        <div class="modal-dialog-scrollable modal-dialog modal-lg" role="document">
            <div class="modal-content">
                <!--Header-->
                <div class="modal-header">
                    <h4 class="modal-title">thông tin chi tiết</h4>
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
                            <th>C</th>
                            <td class="font-weight-normal align-left-10 detail-c"></td>
                        </tr>
                        <tr>
                            <th>Before</th>
                            <td class="font-weight-normal align-left-10 detail-before"></td>
                        </tr>
                        <tr>
                            <th>OU</th>
                            <td class="font-weight-normal align-left-10 detail-ou"></td>
                        </tr>
                        <tr>
                            <th>Issuer DN</th>
                            <td class="font-weight-normal align-left-10 detail-issuerDN"></td>
                        </tr>
                        <tr>
                            <th>Name</th>
                            <td class="font-weight-normal align-left-10 detail-name"></td>
                        </tr>
                        <tr>
                            <th>Revision</th>
                            <td class="font-weight-normal align-left-10 detail-revision"></td>
                        </tr>
                        <tr>
                            <th>Seri</th>
                            <td class="font-weight-normal align-left-10 detail-seri"></td>
                        </tr>
                        <tr>
                            <th>Signature Covers Whole Document</th>
                            <td class="font-weight-normal align-left-10 detail-signatureCoversWholeDocument"></td>
                        </tr>
                        <tr>
                            <th>Signature Integrity And Authenticity</th>
                            <td class="font-weight-normal align-left-10 detail-signatureIntegrityAndAuthenticity"></td>
                        </tr>
                        <tr>
                            <th>Subject Alternative Names</th>
                            <td class="font-weight-normal align-left-10 detail-subjectAlternativeNames"></td>
                        </tr>
                        <tr>
                            <th>Subject DN</th>
                            <td class="font-weight-normal align-left-10 detail-subjectDN"></td>
                        </tr>
                        <tr>
                            <th>Version</th>
                            <td class="font-weight-normal align-left-10 detail-version"></td>
                        </tr>
                        <!-- Add more rows for other fields -->


                        </tbody>
                    </table>

                </div>
                <!--Footer-->
                <div class="modal-footer">
                    <button type="button" class="btn btn-outline-default text-uppercase" id="delete" val="">
                        close
                    </button>
                    <a href="" id="edit" class="btn btn-default text-uppercase edit">chỉnh sửa</a>
                </div>
            </div>
        </div>
    </div>

    <div class="modal fade" id="modal_change_pass_cer" tabindex="-1" role="dialog" aria-labelledby="myModalLabel2"
         aria-hidden="true">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <form action="<%=request.getContextPath() %>/change-pass-cer" method="post"
                      onsubmit="return checkPasswordMatch5()">
                    <div class="modal-header text-center">
                        <h4 class="modal-title w-100 font-weight-bold text-uppercase ">đổi pass certificate</h4>
                        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                            <span aria-hidden="true">&times;</span>
                        </button>
                    </div>
                    <div class="modal-body mx-3">
                        <%

                            if (errors5 != null && !errors5.isEmpty()) { %>
                        <div class="alert alert-warning alert-dismissible fade show" role="alert">
                            <% for (String error : errors5) { %> <strong><%= error %>
                        </strong> <br> <% } %>
                            <button type="button" class="close" data-dismiss="alert" aria-label="Close">
                                <span aria-hidden="true">&times;</span>
                            </button>
                        </div>
                        <%
                                SessionUntil.delItem(request, "errors5");
                            }

                        %>
                        <div class="md-form mb-5">
                            <i class="fas fa-lock prefix grey-text text-danger"></i>
                            <input type="password" id="password_cer_old" name="password_cer_old" required
                                   minlength="6"
                                   title="Password must be at least 6 character"
                                   class="form-control validate">
                            <label data-error="wrong" data-success="right" for="password_cer_old">Mật khẩu cũ</label>
                        </div>
                        <div class="md-form mb-4">
                            <i class="fas fa-repeat prefix grey-text text-danger"></i>
                            <input type="password" id="password_cer_new" name="password_cer_new" required
                                   minlength="6"
                                   title="Password must be at least 6 character"
                                   class="form-control validate">
                            <label data-error="Mật khẩu nhập lại không chính xác" data-success="right"
                                   for="password_cer_new">mật khẩu mới</label>
                        </div>
                        <div class="md-form mb-4">
                            <i class="fas fa-repeat prefix grey-text text-danger"></i>
                            <input type="password" id="repassword_cer_new" name="repassword_cer_new" required
                                   minlength="6"
                                   title="Password must be at least 6 character"
                                   onblur="checkPasswordMatch5()" class="form-control validate">
                            <label data-error="Mật khẩu nhập lại không chính xác" data-success="right"
                                   for="repassword_cer_new">Nhập
                                lại mật khẩu mới</label>
                        </div>
                    </div>
                    <div class="modal-footer d-flex justify-content-center">
                        <button type="submit"
                                class="btn btn-danger waves-effect ">Đổi
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>
    <div class="modal fade" id="modal_extend_cer" tabindex="-1" role="dialog" aria-labelledby="myModalLabel2"
         aria-hidden="true">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <form action="<%=request.getContextPath() %>/extend-cer" method="post"
                      onsubmit="return checkPasswordMatch8()">
                    <div class="modal-header text-center">
                        <h4 class="modal-title w-100 font-weight-bold text-uppercase ">gia hạn certificate</h4>
                        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                            <span aria-hidden="true">&times;</span>
                        </button>
                    </div>
                    <div class="modal-body mx-3">
                        <%
                            if (errors8 != null && !errors8.isEmpty()) { %>
                        <div class="alert alert-warning alert-dismissible fade show" role="alert">
                            <% for (String error : errors8) { %> <strong><%= error %>
                        </strong> <br> <% } %>
                            <button type="button" class="close" data-dismiss="alert" aria-label="Close">
                                <span aria-hidden="true">&times;</span>
                            </button>
                        </div>
                        <%
                                SessionUntil.delItem(request, "errors8");
                            }

                        %>
                        <input type="hidden" name="cerId" id="cerId5"/>
                        <div class="md-form mb-5">
                            <i class="fas fa-lock prefix grey-text text-danger"></i>
                            <input type="password" id="password_cer_old_2" name="password_cer_old_2" required
                                   minlength="6"
                                   title="Password must be at least 6 character"
                                   class="form-control validate">
                            <label data-error="wrong" data-success="right" for="password_cer_old_2">Mật khẩu cũ</label>
                        </div>
                        <div class="md-form mb-4">
                            <i class="fas fa-repeat prefix grey-text text-danger"></i>
                            <input type="password" id="password_cer_new_2" name="password_cer_new_2" required
                                   minlength="6"
                                   title="Password must be at least 6 character"
                                   class="form-control validate">
                            <label data-error="Mật khẩu nhập lại không chính xác" data-success="right"
                                   for="password_cer_new_2">mật khẩu mới</label>
                        </div>
                        <div class="md-form mb-4">
                            <i class="fas fa-repeat prefix grey-text text-danger"></i>
                            <input type="password" id="repassword_cer_new_2" name="repassword_cer_new_2" required
                                   minlength="6"
                                   title="Password must be at least 6 character"
                                   onblur="checkPasswordMatch8()" class="form-control validate">
                            <label data-error="Mật khẩu nhập lại không chính xác" data-success="right"
                                   for="repassword_cer_new_2">Nhập
                                lại mật khẩu mới</label>
                        </div>
                    </div>
                    <div class="modal-footer d-flex justify-content-center">
                        <button type="submit"
                                class="btn btn-danger waves-effect ">gia hạn
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <div class="modal fade" id="modal_sign_document" tabindex="-1" role="dialog"
         aria-labelledby="modalSignDocumentLabel" aria-hidden="true">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <div class="modal-body mx-3">
                    <%
                        if (errors4 != null && !errors4.isEmpty()) { %>
                    <div class="alert alert-warning alert-dismissible fade show" role="alert">
                        <% for (String error : errors4) { %> <strong><%= error %>
                    </strong> <br> <% } %>
                        <button type="button" class="close" data-dismiss="alert" aria-label="Close">
                            <span aria-hidden="true">&times;</span>
                        </button>
                    </div>
                    <%
                            SessionUntil.delItem(request, "errors4");
                        }

                    %>
                    <form action="/sign-bill" method="post" enctype="multipart/form-data">
                        <input type="hidden" id="order_id" name="order_id" value="">
                        <div class="modal-header text-center">
                            <h4 class="modal-title w-100 font-weight-bold text-uppercase">Ký Hóa Đơn</h4>
                            <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                                <span aria-hidden="true">&times;</span>
                            </button>
                        </div>
                        <div class="modal-body mx-3">
                            <div class="md-form mb-5">
                                <i class="fas fa-lock prefix grey-text text-danger"></i>
                                <input type="password" id="password_sign" name="password_sign" required
                                       class="form-control validate">
                                <label data-error="wrong" data-success="right" for="password_sign">Mật khẩu</label>
                            </div>
                            <div class="md-form mb-4">
                                <i class="fas fa-file-upload prefix grey-text text-danger"></i>
                                <input type="file" id="document_file" name="document_file" required
                                       class="form-control validate" accept=".pdf">
                            </div>
                        </div>
                        <div class="modal-footer d-flex justify-content-center">
                            <button type="submit" class="btn btn-danger waves-effect">Ký và Gửi</button>
                        </div>
                    </form>
                </div>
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
                        if
                        (
                                user
                                        !=
                                        null
                        ) {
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
                    <li class="nav-item mr-2">
                        <a class="nav-link text-dark bg-light" id="cẻr" style="font-size: 15px;"
                           data-toggle="tab"
                           href="#panel25"
                           role="tab" aria-controls="panel25-tab" aria-selected="false">danh sách cer</a>
                    </li>
                    <li class="nav-item mr-2">
                        <a class="nav-link text-dark bg-light  "
                           style="font-size: 15px;" id="abc" data-toggle="tab"
                           href="#panel27"
                           role="tab" aria-controls="panel27-tab" aria-selected="false">Danh sách đang vận
                            chuyển</a>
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
                    if
                    (
                            user
                                    !=
                                    null
                    ) {%>
                <div class="">
                    <a class="btn btn-danger btn-sm float-right" href="/logout">Thoát</a>
                    <%
                        if
                        (
                                user
                                        .
                                        getMethod_pass
                                                (
                                                )
                        ) {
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
                    if
                    (
                            user
                                    !=
                                    null
                    ) {
                %>
                <div class="tab-pane fade show active" id="panel21" aria-labelledby="panel21-tab">
                    <div class="card">
                        <div class="card-header   ">
                            <h5 class="my-2 h5  text-danger d-inline-block">Ngày cập nhật cuối
                                cùng: <%=FormatTime
                                        .
                                        format
                                                (
                                                        user
                                                                .
                                                                getUpdated_at
                                                                        (
                                                                        )
                                                        ,
                                                        false
                                                )%>
                            </h5>
                        </div>
                        <div class="card-body mx-4">
                            <%

                                if
                                (
                                        errors
                                                !=
                                                null
                                                &&
                                                !
                                                        errors
                                                                .
                                                                isEmpty
                                                                        (
                                                                        )
                                ) { %>
                            <div class="alert alert-warning alert-dismissible fade show" role="alert">
                                <% for
                                (
                                        String
                                                error
                                        :
                                        errors
                                ) { %> <strong><%= error %>
                            </strong> <br> <% } %>
                                <button type="button" class="close" data-dismiss="alert" aria-label="Close">
                                    <span aria-hidden="true">&times;</span>
                                </button>
                            </div>
                            <%
                                }

                            %>
                            <form action="/user-profile" method="post">
                                <div class="row p-0">
                                    <div class="col-6 " style="padding-left: 0px !important;">
                                        <div class="md-form m-0 mb-4">
                                            <i class="fas fa-user prefix text-danger"></i>
                                            <input type="text" name="name" id="name" class="form-control" required

                                                   pattern="^([\p{L}\s]){1,}[\p{L}]$"
                                                   title="tên phải 2 cụm trở lên"
                                                   value="<%=(user.getName()!=null)?user.getName():""%>">
                                            <label data-error="wrong" data-success="right" for="name">Tên đầy
                                                đủ</label>
                                        </div>
                                        <div class="row mb-4">
                                            <div class="col-6">
                                                <div class="md-outline  input-with-post-icon datepicker">
                                                    <input placeholder="Select date"
                                                           value="<%=user.getBirthD()!=null?FormatTime.format(user.getBirthD(),false):""%>"
                                                           required
                                                           name="birthD"
                                                           id="birthD"
                                                           type="date"
                                                           class="form-control" autocomplete="false">
                                                </div>
                                            </div>
                                            <div class="col-6">
                                                <div class="form-check form-check-inline">
                                                    <input type="radio" class="form-check-input" id="nam"
                                                           name="gender" value="true"
                                                           data-value-type="number" <%=(user.isGender())?"checked":""%>>
                                                    <label class="form-check-label" for="nam">Nam </label>
                                                </div>
                                                <div class="form-check form-check-inline">
                                                    <input type="radio" class="form-check-input" id="nu"
                                                           data-value-type="number"
                                                           name="gender"
                                                           value="false" <%=(!user.isGender())?"checked":""%>>
                                                    <label class="form-check-label" for="nu">Nữ</label>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="md-form m-0 mb-4">
                                            <i class="fa-solid  prefix fa-address-card text-danger "></i>
                                            <input type="text" name="address" id="address" class="form-control"
                                                   required
                                                   value="<%=(user.getAddress()!=null?user.getAddress():"")%>">
                                            <label data-error="wrong" data-success="right" for="address">địa
                                                chỉ</label>
                                        </div>
                                        <select class="mdb-select md-form" data-value-type="number"
                                                name="ProvinceID"
                                                id="tinh">
                                        </select>

                                    </div>
                                    <div class="col-6" style="padding: 0px !important;">
                                        <div class="md-form m-0 mb-4">

                                            <i class="fa-solid prefix fa-envelope text-danger"></i>
                                            <input type="email" name="email" id="email" class="form-control"
                                                   required
                                                   value="<%=(user.getEmail()!=null)?user.getEmail():""%>">
                                            <label data-error="wrong" data-success="right" for="email">Email</label>
                                        </div>
                                        <div class="md-form m-0 mb-4">
                                            <i class="fa-solid prefix fa-phone text-danger"></i>
                                            <input type="text" id="phone" class="form-control"
                                                   pattern="^0\d{9}$"
                                                   title="số điện thoại phải bắt đầu là 0 và có 10 chữ số"
                                                   required
                                                   value="<%=(user.getPhone()!=null)?user.getPhone():""%>"
                                                   name="phone">
                                            <label data-error="wrong" data-success="right" for="phone">Số điện
                                                thoại</label>
                                        </div>
                                        <select class="mdb-select md-form" data-value-type="number"
                                                name="DistrictID"
                                                id="huyen">
                                        </select>
                                        <select class="mdb-select md-form" data-value-type="number" name="WardCode"
                                                id="xa">
                                        </select>

                                    </div>
                                </div>
                                <div class="text-center">
                                    <button type="submit" class="btn btn-danger waves-effect">Cập nhật</button>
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
                                <%=(
                                        user
                                                .
                                                nearBuy
                                                        (
                                                        )
                                                !=
                                                null
                                )
                                        ?
                                        "Ngày mua cuối cùng: "
                                                +
                                                FormatTime
                                                        .
                                                        format
                                                                (
                                                                        user
                                                                                .
                                                                                nearBuy
                                                                                        (
                                                                                        )
                                                                        ,
                                                                        false
                                                                )
                                        :
                                        "Bạn chưa mua sản phẩm nào" %>
                            </h5>
                        </div>

                        <div class="card-body">
                            <% List
                                    <
                                            Order
                                            >
                                    orders
                                    =
                                    user
                                            .
                                            _orders
                                                    (
                                                    );
                                if
                                (
                                        orders
                                                !=
                                                null
                                                &&
                                                !
                                                        orders
                                                                .
                                                                isEmpty
                                                                        (
                                                                        )
                                ) {%>

                            <%--                            Note--%>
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


                                    for
                                    (
                                            int
                                            i
                                            =
                                            0
                                            ;
                                            i
                                                    <
                                                    orders
                                                            .
                                                            size
                                                                    (
                                                                    )
                                            ;
                                            i
                                                    ++
                                    ) {
                                        List
                                                <
                                                        OrderDetail
                                                        >
                                                orderDetails
                                                =
                                                orders
                                                        .
                                                        get
                                                                (
                                                                        i
                                                                )
                                                                .
                                                        _orderDetails
                                                                (
                                                                );
                                        for
                                        (
                                                int
                                                j
                                                =
                                                0
                                                ;
                                                j
                                                        <
                                                        orderDetails
                                                                .
                                                                size
                                                                        (
                                                                        )
                                                ;
                                                j
                                                        ++
                                        ) {
                                            PhoneColor
                                                    pc
                                                    =
                                                    orderDetails
                                                            .
                                                            get
                                                                    (
                                                                            j
                                                                    )
                                                                    .
                                                            _phoneColor
                                                                    (
                                                                    );
                                            Phone
                                                    p
                                                    =
                                                    pc
                                                            .
                                                            _phone
                                                                    (
                                                                    );
                                            PhoneCap
                                                    phc
                                                    =
                                                    orderDetails
                                                            .
                                                            get
                                                                    (
                                                                            j
                                                                    )
                                                                    .
                                                            _phoneCap
                                                                    (
                                                                    );


                                %>
                                <tr>
                                    <th scope="row" class="align-middle text-primary"><%=orders
                                            .
                                            get
                                                    (
                                                            i
                                                    )
                                                    .
                                            getId
                                                    (
                                                    )%>
                                    </th>
                                    <td style="width: 30%;">
                                        <a href="" style="width: 50px;" class="float-left">
                                            <img class="object-fit d-block w-100"
                                                 src="<%=pc.getImage()%>"
                                                 alt="">
                                        </a>
                                        <div style="margin-left: 60px;">
                                            <a href=""
                                               class="text-truncate w-50 text-truncate text-wrap text-break text-ellipsis overflow-hidden"><%=phc
                                                    .
                                                    buildName
                                                            (
                                                            )%>
                                            </a>
                                            <div class="d-block mb-1 ">
                                                <a href="/phone-detail?id=<%=p.getId()%>&colorId=<%=pc.getColorId()%>&capId=<%=phc.getCapId()%>"
                                                   class="mt-1 pr-2 d-inline-block text-primary">Xem chi
                                                    tiết</a>
                                            </div>

                                        </div>
                                    </td>
                                    <td class="text-danger">
                                        <p style="text-decoration: line-through"><%=FormatMoney
                                                .
                                                format
                                                        (
                                                                orderDetails
                                                                        .
                                                                        get
                                                                                (
                                                                                        j
                                                                                )
                                                                                .
                                                                        getPriceOr
                                                                                (
                                                                                )
                                                        )%>
                                        </p>
                                        <p><%=FormatMoney
                                                .
                                                format
                                                        (
                                                                orderDetails
                                                                        .
                                                                        get
                                                                                (
                                                                                        j
                                                                                )
                                                                                .
                                                                        getPriceSale
                                                                                (
                                                                                )
                                                        )%>
                                        </p>

                                    </td>
                                    <td><%=orderDetails
                                            .
                                            get
                                                    (
                                                            j
                                                    )
                                                    .
                                            getCreated_at
                                                    (
                                                    )%>
                                    </td>
                                    <td class="text-danger">
                                        <%=orders
                                                .
                                                get
                                                        (
                                                                i
                                                        )
                                                        .
                                                getStatus
                                                        (
                                                        )%>
                                    </td>


                                    <td class="text-danger d-flex flex-column align-items-start">
                                        <%
                                            if
                                            (
                                                    new
                                                            Timestamp
                                                            (
                                                                    System
                                                                            .
                                                                            currentTimeMillis
                                                                                    (
                                                                                    )
                                                            )
                                                            .
                                                            before
                                                                    (
                                                                            orders
                                                                                    .
                                                                                    get
                                                                                            (
                                                                                                    i
                                                                                            )
                                                                                            .
                                                                                    getTimeTran
                                                                                            (
                                                                                            )
                                                                    )
                                                            &&
                                                            orders
                                                                    .
                                                                    get
                                                                            (
                                                                                    i
                                                                            )
                                                                            .
                                                                    getTranportId
                                                                            (
                                                                            )
                                                                    !=
                                                                    null
                                                            &&
                                                            orders
                                                                    .
                                                                    get
                                                                            (
                                                                                    i
                                                                            )
                                                                            .
                                                                    getStatus
                                                                            (
                                                                            )
                                                                            .
                                                                    equalsIgnoreCase
                                                                            (
                                                                                    "Đang vận chuyển"
                                                                            )
                                            ) {
                                                if
                                                (
                                                        j
                                                                ==
                                                                0
                                                ) {%>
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
                                        <%
                                            if
                                            (
                                                    j
                                                            ==
                                                            0
                                            ) {%>

                                        <a
                                                onclick="downloadBill(this,'/download-bill?id=<%=orders.get(i).getBillId()%>')"
                                                class="download-order">
                                            <i class="fa-solid fa-file-arrow-down"></i> download hóa đơn
                                        </a>
                                        <%
                                            if
                                            (
                                                    orders
                                                            .
                                                            get
                                                                    (
                                                                            i
                                                                    )
                                                                    .
                                                            _bill
                                                                    (
                                                                    )
                                                                    .
                                                            getStatus
                                                                    (
                                                                    )
                                                                    .
                                                            equalsIgnoreCase
                                                                    (
                                                                            "đã ký"
                                                                    )
                                            ) {
                                        %>

                                        <a onclick="downloadBill(this,'/download-bill-signed?id=<%=orders.get(i).getBillId()%>')"
                                           class="download-order-signed"> <i
                                                class="fa-solid fa-file-arrow-down"></i>
                                            download hóa đơn đã ký</a>


                                        <a><i val="<%=orders.get(i).getBillId()%>"
                                              class="fa-regular fa-eye  ">


                                        </i>xem thông tin cer của hóa đơn</a>

                                        <%}%>
                                        <%
                                            if
                                            (
                                                    !
                                                            orders
                                                                    .
                                                                    get
                                                                            (
                                                                                    i
                                                                            )
                                                                            .
                                                                    _bill
                                                                            (
                                                                            )
                                                                            .
                                                                    getStatus
                                                                            (
                                                                            )
                                                                            .
                                                                    equalsIgnoreCase
                                                                            (
                                                                                    "đã ký"
                                                                            )
                                                            &&
                                                            orders
                                                                    .
                                                                    get
                                                                            (
                                                                                    i
                                                                            )
                                                                            .
                                                                    _bill
                                                                            (
                                                                            )
                                                                            .
                                                                    getCreated_at
                                                                            (
                                                                            )
                                                                            .
                                                                    after
                                                                            (
                                                                                    new
                                                                                            Timestamp
                                                                                            (
                                                                                                    System
                                                                                                            .
                                                                                                            currentTimeMillis
                                                                                                                    (
                                                                                                                    )
                                                                                                            -
                                                                                                            60
                                                                                                                    *
                                                                                                                    60
                                                                                                                    *
                                                                                                                    1000
                                                                                            )
                                                                            )
                                            ) {
                                        %>
                                        <a val="<%=orders.get(i).getId()%>" class="sign_document"> <i
                                                class="fa-solid fa-signature"></i>
                                            ký hóa đơn</a>

                                        <a val="<%=orders.get(i).getId()%>" class="import_bill_signed"> <i
                                                class="fa-solid fa-signature"></i>
                                            import hóa đơn đã ký</a>
                                        <%}%>
                                        <%
                                            }
                                        %>
                                    </td>
                                </tr>
                                <%
                                        }
                                    }
                                %>
                                </tbody>
                            </table>
                            <%
                            } else {
                            %>
                            <div class=" text-center d-flex justify-content-center align-items-center ">
                                <a href="/phone-filter"
                                   class="btn btn-danger btn-lg px-5 ">Mua sắm</a>
                            </div>

                            <%}%>
                        </div>

                    </div>

                </div>

                <div class="tab-pane fade  " id="panel24" role="panel24" aria-labelledby="panel24-tab">
                    <div>

                    </div>
                    <div class="card">
                        <div class="card-header">
                            <h5 class="my-2 h5 text-danger d-inline-block">Ngày đăng nhập cuối
                                cùng: <%=FormatTime
                                        .
                                        format
                                                (
                                                        user
                                                                .
                                                                nearLogin
                                                                        (
                                                                        )
                                                        ,
                                                        false
                                                )%>
                            </h5>
                            <a class="btn btn-danger btn-sm float-right" id="delete-log-all">Xóa tất cả</a>
                        </div>
                        <div class="card-body">
                            <% List
                                    <
                                            HistoryLogin
                                            >
                                    hl
                                    =
                                    user
                                            .
                                            _historyLogin
                                                    (
                                                    );
                                if
                                (
                                        hl
                                                !=
                                                null
                                                &&
                                                !
                                                        hl
                                                                .
                                                                isEmpty
                                                                        (
                                                                        )
                                ) {
                            %>
                            <table id="dtMaterialDesignExample4" class="table " cellspacing="0" width="100%">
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
                                    for
                                    (
                                            HistoryLogin
                                                    h
                                            :
                                            hl
                                    ) {

                                %>
                                <tr>

                                    <td class="align-middle justify-content-center"><%=h
                                            .
                                            getUserAgent
                                                    (
                                                    )%>
                                    </td>
                                    <td class="justify-content-center align-middle"><%=h
                                            .
                                            getIp
                                                    (
                                                    )%>
                                    </td>
                                    <td class="justify-content-center align-middle"><%=h
                                            .
                                            getDevice
                                                    (
                                                    )%>
                                    </td>
                                    <td class="justify-content-center align-middle"><%=h
                                            .
                                            getBrowser
                                                    (
                                                    )%>
                                    </td>
                                    <td class="justify-content-center align-middle"><%=h
                                            .
                                            getCreated_at
                                                    (
                                                    )%>
                                    </td>
                                    <td class="justify-content-center align-middle">

                                        <a> <i class="fa-regular fa-trash-can mr-1" val="<%=h.getId()%>"></i>
                                            Xóa</a>
                                    </td>

                                </tr>

                                <%}%>
                                </tbody>
                            </table>
                            <%
                            } else {
                            %>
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
                <div class="tab-pane fade  " id="panel25" role="panel25" aria-labelledby="panel25-tab">
                    <div>

                    </div>
                    <div class="card">
                        <div class="card-header">
                            <h5 class="my-2 h5 text-danger d-inline-block">Ngày tạo
                                key: <%=FormatTime
                                        .
                                        format
                                                (
                                                        user
                                                                .
                                                                getCreated_at
                                                                        (
                                                                        )
                                                        ,
                                                        false
                                                )%>
                            </h5>
                            <%
                                Optional
                                        <
                                                Certificate
                                                >
                                        cer
                                        =
                                        CerDAO
                                                .
                                                getInstance
                                                        (
                                                        )
                                                        .
                                                getCer
                                                        (
                                                                " and userId  = "
                                                                        +
                                                                        user
                                                                                .
                                                                                getId
                                                                                        (
                                                                                        )
                                                                        +
                                                                        " and status='SELECTED'"
                                                        );
                                if
                                (
                                        cer
                                                !=
                                                null
                                                &&
                                                !
                                                        cer
                                                                .
                                                                isEmpty
                                                                        (
                                                                        )
                                ) {


                            %>
                            <a class="btn btn-danger btn-sm float-right" id="inform_revealed">Thông báo key bị
                                lộ</a>

                            <%
                                }%>
                            <a class="btn btn-danger btn-sm float-right" id="import_cer">import cer</a>
                            <a class="btn btn-danger btn-sm float-right" id="create_cer">Tạo cer</a>
                            <%
                                if
                                (
                                        CerDAO
                                                .
                                                getInstance
                                                        (
                                                        )
                                                        .
                                                getCer
                                                        (
                                                                " and userId = "
                                                                        +
                                                                        user
                                                                                .
                                                                                getId
                                                                                        (
                                                                                        )
                                                                        +
                                                                        " and status='SELECTED'"
                                                        )
                                                        .
                                                isPresent
                                                        (
                                                        )
                                ) {

                            %>

                            <a class="btn btn-danger btn-sm float-right" id="change_pass_cer">đổi password cer</a>
                            <%}%>
                        </div>
                        <div class="card-body">
                            <% List
                                    <
                                            Certificate
                                            >
                                    cers
                                    =
                                    user
                                            .
                                            _certificates
                                                    (
                                                    );
                                if
                                (
                                        cers
                                                !=
                                                null
                                                &&
                                                !
                                                        cers
                                                                .
                                                                isEmpty
                                                                        (
                                                                        )
                                ) {
                            %>
                            <table id="dtMaterialDesignExample3" class="table " cellspacing="0" width="100%">
                                <thead>
                                <tr>
                                    <th scope="col">ngày tạo</th>
                                    <th scope="col">ngày hết hạn</th>
                                    <th scope="col">ngày update</th>
                                    <th scope="col">trạng thái</th>
                                    <th scope="col">xem thông tin chi tiết</th>
                                </tr>
                                </thead>
                                <tbody>
                                <%
                                    for
                                    (
                                            Certificate
                                                    h
                                            :
                                            cers
                                    ) {

                                %>
                                <tr>

                                    <td class="align-middle justify-content-center"><%=FormatTime
                                            .
                                            format
                                                    (
                                                            h
                                                                    .
                                                                    getCreated_at
                                                                            (
                                                                            )
                                                            ,
                                                            false
                                                    )%>
                                    </td>
                                    <td class="justify-content-center align-middle"><%=FormatTime
                                            .
                                            format
                                                    (
                                                            h
                                                                    .
                                                                    getEndDate
                                                                            (
                                                                            )
                                                            ,
                                                            false
                                                    )%>
                                    </td>
                                    <td class="justify-content-center align-middle"><%=FormatTime
                                            .
                                            format
                                                    (
                                                            h
                                                                    .
                                                                    getUpdated_at
                                                                            (
                                                                            )
                                                            ,
                                                            false
                                                    )%>
                                    </td>
                                    <td class="justify-content-center align-middle"><%=h
                                            .
                                            getStatus
                                                    (
                                                    )%>
                                    </td>
                                    <td><a val="<%=h.getId()%>" class="xem-cer"> <i
                                            class="fa-solid fa-arrows-to-eye"></i>
                                        chi tiết </a>
                                        <br/>

                                        <a

                                                onclick="downloadBill(this,'/download-cer?id=<%=h.getId()%>')"
                                        >
                                            <i class="fa-solid fa-download"></i>
                                            download cer </a>
                                        <br/>
                                        <a val="<%=h.getId()%>" class="down-cer"><i
                                                class="fa-solid fa-file-arrow-down"></i>
                                            download detail cer </a>
                                        <% if (h.getStatus().equals("EXPIRED")) { %>
                                        <br/>
                                        <a val="<%=h.getId()%>" class="extend-cer"> <i class="fa-solid fa-recycle"></i>
                                            gia hạn</a>
                                        <%}%>
                                    </td>
                                </tr>

                                <%}%>
                                </tbody>
                            </table>
                            <%
                            } else {
                            %>
                            <div class="alert alert-warning alert-dismissible fade show" role="alert">
                                <strong>Bạn chưa cer nào vui lòng tạo để mua hàng</strong>
                                <button type="button" class="close" data-dismiss="alert" aria-label="Close">
                                    <span aria-hidden="true">&times;</span>
                                </button>
                            </div>
                            <%}%>
                        </div>
                    </div>
                </div>
                <div class="tab-pane fade " id="panel27" role="panel27"
                     aria-labelledby="panel27-tab">
                    <div class="card">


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
                                                    nearTran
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
                                                                nearTran
                                                                        (
                                                                        )
                                                        ,
                                                        false
                                                )%>
                            </h5>
                            <%
                                    }
                                }%>
                            <h5 class="my-2 h5 text-danger d-inline-block" id="mount_wish">Số lượng vận
                                chuyển <%=user
                                        .
                                        tranning
                                                (
                                                )
                                                .
                                        size
                                                (
                                                )%>
                            </h5>
                        </div>
                        <div class="card-body">
                            <div id="timeline"></div>
                        </div>
                    </div>
                </div>
                <%}%>
                <div class="tab-pane fade  <%=(user==null)?"show active":""%>" id="panel23" role="panel23"
                     aria-labelledby="panel23-tab">
                    <div class="card">

                        <%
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
                            <%
                                    }
                                }%>
                            <h5 class="my-2 h5 text-danger d-inline-block" id="mount_wish">Số lượng yêu
                                thích: <%=keys
                                        .
                                        size
                                                (
                                                )%>
                            </h5>
                        </div>
                        <div class="card-body">
                            <%
                                if
                                (
                                        !
                                                keys
                                                        .
                                                        isEmpty
                                                                (
                                                                )
                                ) {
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
                                             src="<%=phoneColor.getImage()%>"
                                             alt=""></td>
                                    <td class="align-middle justify-content-center"><%=phoneColor
                                            .
                                            _color
                                                    (
                                                    )
                                                    .
                                            getName
                                                    (
                                                    )%>
                                    </td>
                                    <td class="justify-content-center align-middle"><%=FormatMoney
                                            .
                                            format
                                                    (
                                                            phoneCap
                                                                    .
                                                                    getPriceOr
                                                                            (
                                                                            )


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
    <script src="${pageContext.request.contextPath}/lib/mdb4/js/addons/datatables.min.js"></script>
    <script>
        // $('.download-order').click(function () {
        //     console.log("da");
        //     const id = $(this).data('bill-id');
        //     window.location.assign('/download-bill?id=' + id);
        //     alert('thành công', 'success')
        // });

        function downloadBill(element, url) {
            window.location.assign(url);
            alert('thành công', 'success');
        }


        <%if(stringStringMap !=null){%>
        $('#viewDetail_cer').modal();
        <%}%>

        function checkPasswordMatch() {
            var password = document.getElementById("password_cer").value;
            var repassword = document.getElementById("repassword_cer").value;
            if (password != repassword) {
                return false
            } else {
                return true
            }
        }

        function checkPasswordMatch5() {
            var password = document.getElementById("password_cer_new").value;
            var repassword = document.getElementById("repassword_cer_new").value;
            if (password != repassword) {
                return false
            } else {
                return true
            }
        }

        function checkPasswordMatch8() {
            var password = document.getElementById("password_cer_new_2").value;
            var repassword = document.getElementById("repassword_cer_new_2").value;
            if (password != repassword) {
                return false
            } else {
                return true
            }
        }

        let table;

        <%if(user!=null){

            int idTinh2 = user.getProvinceID();
            int idHuyen2 = user.getDistrictID();
            String idXa2 = user.getWardCode();
            String token = TranportUntil.getAccessToken();
            %>
        let table2;
        let table4;
        <%
                  List<Order> os = user.tranning();
                  if(!os.isEmpty()){
                  for (Order ooo:os){%>
        $('<div>').attr('id', 'timeline<%=ooo.getId()%>').appendTo('#timeline');
        Highcharts.chart('timeline<%=ooo.getId()%>', {
            chart: {
                type: 'timeline'
            },
            accessibility: {
                screenReaderSection: {
                    beforeChartFormat: '<h5>{chartTitle}</h5>' +
                        '<div>{typeDescription}</div>' +
                        '<div>{chartSubtitle}</div>' +
                        '<div>{chartLongdesc}</div>' +
                        '<div>{viewTableButton}</div>'
                },
                point: {
                    valueDescriptionFormat: '{index}. {point.label}. {point.description}.'
                }
            },
            xAxis: {
                visible: false
            },
            yAxis: {
                visible: false
            },
            title: {
                text: 'Order <%=ooo.getId()%> '
            },
            colors: [
                '#4185F3',
                '#427CDD',
                '#406AB2',
            ],
            series: [{
                data: [{
                    name: '<%=ooo.getCreated_at()%> ngày tạo',
                    description: '<%=ooo.getTotalMount()%> cái'
                }, {
                    name: '<%=ooo.getUpdated_at()%> ngày xác nhận',
                    description: '<%=ooo.getTotal()%> đ '
                }, {
                    name: '<%=ooo.getTimeTran()%> ngày đến',
                    description: '<%=ooo.getFeeship()%> đ '
                }]
            }]
        });
        <%}%>
        <%}%>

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
            }
        }


        const provinceId6 = <%=idTinh2%>;
        const districId6 = <%=idHuyen2%>;
        const wardCode6 = <%=idXa2%>;

        function getTinh() {
            $.ajax({
                url: "http://140.238.54.136/api/province",
                headers: {
                    "Authorization": "<%=token%>"
                },
                type: "GET",
                dataType: "json",
                contentType: 'application/json'
            }).done(function (responseText) {
                if (responseText.original.status === 200) {
                    let data = responseText.original.data;
                    let html = '';
                    for (let i = 0; i < data.length; i++) {
                        html += '<option value="' + data[i].ProvinceID + '" ' + (provinceId6 === data[i].ProvinceID ? "selected" : "") + ' >' + data[i].ProvinceName + '</option>';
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
        }


        function getHuyen(huyen) {
            $.ajax({
                url: "http://140.238.54.136/api/district",
                headers: {
                    "Authorization": "<%=token%>"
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
                        html += '<option value="' + data[i].DistrictID + '" ' + (districId6 === data[i].DistrictID ? "selected" : "") + '>' + data[i].DistrictName + '</option>';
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
        }

        $('#tinh').on('change', function (e) {
            let id = $(this).val();
            getHuyen(id);

        })

        function getXa(xa) {
            $.ajax({
                url: "http://140.238.54.136/api/ward",
                headers: {
                    "Authorization": "<%=token%>"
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
                        html += '<option value="' + data[i].WardCode + '" ' + (String(wardCode6) === data[i].WardCode ? "selected" : "") + ' >' + data[i].WardName + '</option>';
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
        }


        $('#huyen').on('change', function (e) {
            let id = $(this).val();
            getXa(id);

        })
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
        let tabId = '';


        $(document).ready(function () {

            $('.mdb-select').materialSelect();
            $('#modal_create_cer').on('show.bs.modal', function () {
                window.history.replaceState("", "", '/user-profile' + tabId + '#show5');
            });
            $('#modal_import_cer').on('show.bs.modal', function () {
                window.history.replaceState("", "", '/user-profile' + tabId + '#show9');
            });
            $('#modal_change_pass_cer').on('show.bs.modal', function () {
                window.history.replaceState("", "", '/user-profile' + tabId + '#show8');
            });
            $('#download_cerPass').on('show.bs.modal', function () {
                window.history.replaceState("", "", '/user-profile' + tabId + '#show11');
            });
            $('#modal_extend_cer').on('show.bs.modal', function () {
                window.history.replaceState("", "", '/user-profile' + tabId + '#show7');
            });
            $('#viewDetail_cerPass').on('show.bs.modal', function () {
                window.history.replaceState("", "", '/user-profile' + tabId + '#show12');
            });
            $(".sign_document").click(function () {
                let id_o = $(this).attr('val')
                $("#order_id").val(id_o);
                const newUrl = "/user-profile" + tabId + "#show6";
                window.history.replaceState("", "", newUrl);

                $('#modal_sign_document').modal();
            });

            $(".import_bill_signed").click(function () {
                let id_o = $(this).attr('val')
                $('#import_bill_signed_id').val(id_o);
                const newUrl = "/user-profile" + tabId + "#show10";
                window.history.replaceState("", "", newUrl);

                $('#modal_import_bill_signed').modal();
            });
            $('#modal_create_cer').on('hide.bs.modal', function () {
                window.history.replaceState("", "", "/user-profile" + tabId);
            });
            $('#modal_import_cer').on('hide.bs.modal', function () {
                window.history.replaceState("", "", "/user-profile" + tabId);
            });
            $('#modal_change_pass_cer').on('hide.bs.modal', function () {
                window.history.replaceState("", "", "/user-profile" + tabId);
            });
            $('#download_cerPass').on('hide.bs.modal', function () {
                window.history.replaceState("", "", "/user-profile" + tabId);
            });
            $('#modal_extend_cer').on('hide.bs.modal', function () {
                window.history.replaceState("", "", "/user-profile" + tabId);
            });
            $('#viewDetail_cerPass').on('hide.bs.modal', function () {
                window.history.replaceState("", "", "/user-profile" + tabId);
            });
// Update the URL when the "Change Password" button is clicked
            $("#create_cer").click(function () {
                const newUrl = "/user-profile" + tabId + "#show5";
                window.history.replaceState("", "", newUrl);
                $('#modal_create_cer').modal();
            });
            $("#import_cer").click(function () {
                const newUrl = "/user-profile" + tabId + "#show9";
                window.history.replaceState("", "", newUrl);
                $('#modal_import_cer').modal();
            });
            $("#change_pass_cer").click(function () {
                const newUrl = "/user-profile" + tabId + "#show5";
                window.history.replaceState("", "", newUrl);
                $('#modal_change_pass_cer').modal();
            });
            $(".extend-cer").click(function () {
                $('#cerId5').val($(this).attr('val'));
                const newUrl = "/user-profile" + tabId + "#show7";
                window.history.replaceState("", "", newUrl);
                $('#modal_extend_cer').modal();
            });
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
            $('#inform_revealed').on('click', function () {
                let current = $(this);
                Swal.fire({
                    title: 'Are you sure your key is revealed ?',
                    text: "You won't be able to buy anything unless you create new certificate!",
                    icon: 'warning',
                    showCancelButton: true,
                    confirmButtonColor: '#3085d6',
                    cancelButtonColor: '#d33',
                    confirmButtonText: 'Yes, it is revealed!'
                }).then((result) => {
                    if (result.value === true) {
                        $("div.loading").show();
                        $.ajax({
                            type: 'POST', url: "/revealed-cer",
                            dataType: 'json',
                            contentType: 'application/json',
                            data: JSON.stringify({}),
                        }).done(function (responseText) {
                            // table4.ajax.reload();
                            $("div.loading").hide();
                            Swal.fire({
                                title: 'Xóa thành công',
                                icon: 'Success',
                                showCancelButton: true,
                                confirmButtonColor: '#3085d6',
                                cancelButtonColor: '#d33',
                                confirmButtonText: 'Yes, '
                            }).then((result) => {
                                location.reload();

                            })

                        }).fail(function (jqXHR, status, error) {
                            if (jqXHR.status !== 500) {
                                warningAlert(jqXHR.responseText);
                            } else warningAlert("Xảy ra lỗi. <br/>Vui lòng liên hệ Admin để sửa lỗi.");
                        })

                    }
                })
            });
            $('#viewDetail_cer').on("hidden.bs.modal", function () {
                <% SessionUntil.delItem(request,"stringStringMap"); %>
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
            $('.xem-cer').on('click', function (e) {
                const id = $(this).attr('val');
                $('#viewcer-id').val(id);
                $('#viewDetail_cerPass').modal();

                const newUrl = "/user-profile" + tabId + "#show12";
                window.history.replaceState("", "", newUrl);
            })
            $('.down-cer').on('click', function (e) {
                const id = $(this).attr('val');
                $('#download-cer-id').val(id);
                const newUrl = "/user-profile" + tabId + "#show11";
                window.history.replaceState("", "", newUrl);
                $('#download_cerPass').modal();
            });

            $(window).on('load', function () {
                const url = location.href.replace(/\/$/, "");


// Show the modal if the URL ends with "#show2"
                if (url.endsWith("#show2")) {
                    $('#modal_change_pass').modal();
                }
                if (url.endsWith("#show5")) {
                    $('#modal_create_cer').modal();
                }
                if (url.endsWith("#show9")) {
                    $('#modal_import_cer').modal();
                }
                if (url.endsWith("#show7")) {
                    $('#modal_extend_cer').modal();
                }
                if (url.endsWith("#show8")) {
                    $('#modal_change_pass_cer').modal();
                }
                if (url.endsWith("#show11")) {
                    $('#download_cerPass').modal();
                }
                if (url.endsWith("#show6")) {
                    $('#modal_sign_document').modal();
                }
                if (url.endsWith("#show10")) {
                    $('#modal_import_bill_signed').modal();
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
                <% if (errors3 != null && !errors3.isEmpty()) { %>
// Show the modal if there are errors
                window.history.replaceState("", "", tabId + "#show5");
                $('#modal_create_cer').modal();
                <% } %>
                <% if (errors5 != null && !errors5.isEmpty()) { %>
// Show the modal if there are errors
                window.history.replaceState("", "", tabId + "#show8");
                $('#modal_change_pass_cer').modal();

                <% } %>  <% if (errors9 != null && !errors9.isEmpty()) { %>
// Show the modal if there are errors
//                 window.history.replaceState("", "", tabId + "#show11");
//                 $('#download_cerPass').modal();

                <% } %><% if (errors8 != null && !errors8.isEmpty()) { %>
// Show the modal if there are errors
                window.history.replaceState("", "", tabId + "#show7");
                $('#modal_extend_cer').modal();

                <% } %>   <% if (errors7 != null && !errors7.isEmpty()) { %>
// Show the modal if there are errors
                window.history.replaceState("", "", tabId + "#show12");
                $('#viewDetail_cerPass').modal();

                <% } %>
// Update the URL when a tab is clicked
                $('a[data-toggle="tab"]').on("click", function () {
                    tabId = $(this).attr("href");
                    if (tabId === '#panel21') getTinh();
                    const currentUrl = window.location.href;
                    console.log(tabId)
                    const newUrl = currentUrl.split("#")[0] + tabId;
                    history.replaceState(null, null, newUrl);
                });

// Update the URL when the modal is shown or hidden
                $('#modal_change_pass').on('show.bs.modal', function () {
                    window.history.replaceState("", "", '/user-profile' + tabId + '#show2');
                });

                $('#modal_change_pass').on('hide.bs.modal', function () {
                    window.history.replaceState("", "", "/user-profile" + tabId);
                });
                $('#modal_sign_document').on('show.bs.modal', function () {
                    window.history.replaceState("", "", '/user-profile' + tabId + '#show6');
                });

                $('#modal_sign_document').on('hide.bs.modal', function () {
                    window.history.replaceState("", "", "/user-profile" + tabId);
                });
                $('#modal_import_bill_signed').on('show.bs.modal', function () {
                    window.history.replaceState("", "", '/user-profile' + tabId + '#show10');
                });

                $('#modal_import_bill_signed').on('hide.bs.modal', function () {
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
            table4 = $('#dtMaterialDesignExample4').DataTable();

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


        });
        <%}%>
        $(document).ready(function () {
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

            $('#dtMaterialDesignExample4_wrapper').find('label').each(function () {
                $(this).parent().append($(this).children());
            });
            $('#dtMaterialDesignExample4_wrapper .dataTables_filter').find('input').each(function () {
                const $this = $(this);
                $this.attr("placeholder", "Search");
                $this.removeClass('form-control-sm');
            });
            $('#dtMaterialDesignExample4_wrapper .dataTables_length').addClass('d-flex flex-row');
            $('#dtMaterialDesignExample4_wrapper .dataTables_filter').addClass('md-form');
            $('#dtMaterialDesignExample4_wrapper select').removeClass(
                'custom-select custom-select-sm form-control form-control-sm');
            $('#dtMaterialDesignExample4_wrapper select').addClass('mdb-select');
            $('#dtMaterialDesignExample4_wrapper .mdb-select').materialSelect();
            $('#dtMaterialDesignExample4_wrapper .dataTables_filter').find('label').remove();
            $('#dtMaterialDesignExample4_wrapper .pagination').addClass('pg-red');
        });

        $(".fa-eye").click(function () {
            let id_o = $(this).attr('val')
            $.ajax({
                url: "/api/view-bill?id=" + id_o,
            }).done(function (responseText) {
                $('#viewDetail_cerBill').modal();
                $('#viewDetail_cerBill .detail-st').text(responseText.ST);
                $('#viewDetail_cerBill .detail-c').text(responseText.C);
                $('#viewDetail_cerBill .detail-before').text(responseText.before);
                $('#viewDetail_cerBill .detail-ou').text(responseText.OU);
                $('#viewDetail_cerBill .detail-issuerDN').text(responseText.issuerDN);
                $('#viewDetail_cerBill .detail-name').text(responseText.name);
                $('#viewDetail_cerBill .detail-revision').text(responseText.revision);
                $('#viewDetail_cerBill .detail-seri').text(responseText.seri);
                $('#viewDetail_cerBill .detail-signatureCoversWholeDocument').text(responseText.signatureCoversWholeDocument);
                $('#viewDetail_cerBill .detail-signatureIntegrityAndAuthenticity').text(responseText.signatureIntegrityAndAuthenticity);
                $('#viewDetail_cerBill .detail-subjectAlternativeNames').text(responseText.subjectAlternativeNames);
                $('#viewDetail_cerBill .detail-subjectDN').text(responseText.subjectDN);
                $('#viewDetail_cerBill .detail-version').text(responseText.version);

            }).fail(function () {
                if (jqXHR.status !== 500) {
                    warningAlert('Lỗi liệu lỗi');
                } else warningAlert("Xảy ra lỗi. <br/>Vui lòng liên hệ Admin.");
            });
        });
    </script>
    <%@include file="/common/web/apicart.jsp" %>
</content>


</body>

</html>
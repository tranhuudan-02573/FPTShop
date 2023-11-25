<%@ page import="vn.edu.hcmuaf.fit.api.orders.Order" %>
<%@ page import="vn.edu.hcmuaf.fit.api.orders.OrderDAO" %>
<%@ page import="vn.edu.hcmuaf.fit.until.SessionUntil" %>
<%@ page import="java.util.List" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@include file="/common/taglib.jsp" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <%--    <title>Tạo mới đơn hàng</title>--%>
    <%--    <!-- Bootstrap core CSS -->--%>
    <%--    <!-- Custom styles for this template -->--%>
    <content tag="local_style">
        <link href="./assets/bootstrap.min.css" rel="stylesheet"/>
        <link href="/views/web/vnpay/assets/jumbotron-narrow.css" rel="stylesheet">
        <script src="./assets/jquery-1.11.3.min.js"></script>
        <link href="https://pay.vnpay.vn/lib/vnpay/vnpay.css" rel="stylesheet"/>
    </content>
</head>

<body>
<%
    Integer total = null;
    List<String> errors = (List<String>) request.getAttribute("errors");
    Integer mount = null;
    Integer orderId = null;
    Integer id = (Integer) request.getAttribute("id");
    Order order =   OrderDAO.getInstance().get(" and id = " + id, Order.class, null).get();
    if (id != null) {
        total = order.getTotal();
        orderId = order.getId();
        mount = order.getTotalMount();
    } else {
        SessionUntil.set(request, "type", "error");
        SessionUntil.set(request, "message", "lỗi thanh toán");

        response.sendRedirect("/home");
    }
%>
<div class="container my-5 ">

    <form id="frmCreateOrder" >
        <div class="row">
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
            <div class="col-6">
                <div class="form-group">
                    <label for="amount">Số tiền</label>
                    <input class="form-control" data-val="true" data-val-number="The field Amount must be a number."
                           data-val-required="The Amount field is required." id="amount" disabled
                           name="amount" type="number" value="<%=total%>"/>
                </div>
                <div class="form-group">
                    <label for="total">số lượng</label>
                    <input class="form-control"
                           id="total" disabled
                           type="number" value="<%=mount%>"/>
                </div>
                <div class="form-group">
                    <label for="orderId"> mã đơn hàng</label>
                    <input class="form-control"
                           id="orderId" disabled name="orderId"
                           type="number" value="<%=orderId%>"/>
                </div>
                <div class="form-group">
                    <label for="ordertype"> loại thanh toán</label>
                    <input class="form-control"
                           id="ordertype" disabled name="ordertype"
                           type="text" value="Thanh toán đơn hàng"/>
                </div>
            </div>
            <div class="col-6">
                <div class="row">
                    <div class="col-12"><h5>Chọn phương thức thanh toán</h5></div>

                    <!-- Material inline 1 -->
                    <div class="col-6 p-4">
                        <div class="form-check form-check-inline">
                            <input type="radio" class="form-check-input" id="materialInline1" checked name="bankCode"
                                   value="">
                            <label class="form-check-label" for="materialInline1">Cổng thanh toán chính</label>
                        </div>
                    </div>

                    <div class="col-6 p-4">
                        <!-- Material inline 2 -->
                        <div class="form-check form-check-inline">
                            <input type="radio" class="form-check-input" id="materialInline2" name="bankCode"
                                   value="VNPAYQR">
                            <label class="form-check-label" for="materialInline2"> Thanh toán bằng ứng dụng hỗ trợ
                                VNPAYQR</label>
                        </div>
                    </div>

                    <div class="col-6 p-4">
                        <!-- Material inline 3 -->
                        <div class="form-check form-check-inline">
                            <input type="radio" class="form-check-input" id="materialInline3" name="bankCode"
                                   value="VNBANK">
                            <label class="form-check-label" for="materialInline3">Thanh toán qua thẻ ATM/Tài khoản nội
                                địa</label>
                        </div>
                    </div>
                    <div class="col-6 p-4">
                        <div class="form-check form-check-inline">
                            <input type="radio" class="form-check-input" id="materialInline4" name="bankCode"
                                   value="INTCARD">
                            <label class="form-check-label" for="materialInline4">Thanh toán qua thẻ quốc tế</label>
                        </div>
                    </div>

                </div>
                <div class="row mt-2">
                    <div class="col-12">
                        <h5>Chọn ngôn ngữ giao diện thanh toán</h5></div>
                    <!-- Material inline 1 -->
                    <div class="col-6 p-4">
                        <div class="form-check form-check-inline">
                            <input type="radio" class="form-check-input" id="materialInline5" checked name="language"
                                   value="vn">
                            <label class="form-check-label" for="materialInline5">Tiếng việt</label>
                        </div>
                    </div>
                    <div class="col-6 p-4">
                        <!-- Material inline 2 -->
                        <div class="form-check form-check-inline">
                            <input type="radio" class="form-check-input" id="materialInline7" name="language"
                                   value="en">
                            <label class="form-check-label" for="materialInline7">Tiếng anh</label>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <button type="submit" class="btn btn-default">Thanh toán</button>
    </form>
    <footer class="footer">
        <p>&copy; VNPAY 2020</p>
    </footer>
</div>
<content tag="local_script">
    <script src="https://pay.vnpay.vn/lib/vnpay/vnpay.min.js"></script>
    <script type="text/javascript">
        $("#frmCreateOrder").submit(function () {
            $('#amount').prop('disabled', false);
            $('#ordertype').prop('disabled', false);
            $('#orderId').prop('disabled', false);
            var postData = $("#frmCreateOrder").serialize();
            $.ajax({
                type: "POST",
                url: "/pay/ajax",
                data: postData,
                dataType: 'json',
                success: function (x) {
                    if (x.code === '00') {
                        if (window.vnpay) {
                            vnpay.open({width: 768, height: 600, url: x.data});
                        } else {
                            location.href = x.data;
                        }
                        return false;
                    } else {
                        alert(x.Message);
                    }
                }
            });
            return false;
        });
    </script>
</content>
</body>
</html>
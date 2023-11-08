<%@ page import="vn.edu.hcmuaf.fit.until.SessionUntil" %>
<%@ page import="vn.edu.hcmuaf.fit.constant.Variable" %>
<%@ page import="vn.edu.hcmuaf.fit.api.users.User" %>
<%@ page import="java.util.List" %>
<%@ page import="vn.edu.hcmuaf.fit.api.brands.Brand" %>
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
<body class="fixed-sn mdb-skin">

<!--/.Double navigation-->
<main class="mt-1">
    <%
        List<String> errors2 = (List<String>) request.getAttribute("errors2");

        String pass = (String) request.getAttribute("password");
    %>
    <div class="container-fluid panel-scroll">

        <div id="container">
            <div class="row col col-12 col-sm-12 col-md-12 col-lg-12 ml-auto mr-auto float-none pl-1 pr-0">
                <div class="col col-12 p-0">
                    <div class="card card-cascade narrower ml-2 mr-2 mb-1 ">
                        <div class="view view-cascade gradient-card-header blue-gradient   ">
                            <div class="text-center w-100 text-uppercase"> Thay đổi mật khẩu tài khoản vận chuyển</div>
                        </div>

                        <div class="card-body">
                            <div class="row w-100 mx-auto">
                                <div class="col-12">
                                    <%

                                        if (errors2 != null && !errors2.isEmpty()) { %>
                                    <div class="alert alert-warning alert-dismissible fade show" role="alert">
                                        <% for (String error : errors2) { %> <strong><%= error %>
                                    </strong> <br> <% } %>
                                        <button type="button" class="close" data-dismiss="alert" aria-label="Close">
                                            <span aria-hidden="true">&times;</span>
                                        </button>
                                    </div>
                                    <%}%>
                                    <form action="/admin/info/transport/change-pass" method="post"
                                          onsubmit="return checkPasswordMatch()">
                                        <!-- Grid row -->
                                        <div class="form-row">
                                            <!-- Grid column -->
                                            <div class="col-md-12">
                                                <!-- Material input -->
                                                <div class="md-form form-group">
                                                    <input type="password" id="pass-old" required
                                                           pattern="^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$"
                                                           value="<%=pass!=null?pass:""%>"

                                                           title="Password must be at least 8 characters long and contain at least one uppercase letter, one lowercase letter, one number, and one special character (@$!%*?&)"
                                                           name="pass-old" class="form-control validate">
                                                    <label data-error="wrong" data-success="right" for="pass-old">Mật
                                                        khẩu cũ</label>
                                                </div>
                                            </div>
                                            <div class="col-md-6">
                                                <!-- Material input -->
                                                <div class="md-form form-group">
                                                    <input type="password" id="password" name="pass-new" required
                                                           pattern="^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$"
                                                           title="Password must be at least 8 characters long and contain at least one uppercase letter, one lowercase letter, one number, and one special character (@$!%*?&)"
                                                           class="form-control validate">
                                                    <label data-error="wrong" data-success="right" for="password">Mật
                                                        khẩu mới</label>
                                                </div>
                                            </div>
                                            <div class="col-md-6">
                                                <!-- Material input -->
                                                <div class="md-form form-group">
                                                    <input type="password" id="repassword" name="repass-new" required
                                                           pattern="^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$"
                                                           title="Password must be at least 8 characters long and contain at least one uppercase letter, one lowercase letter, one number, and one special character (@$!%*?&)"
                                                           onblur="checkPasswordMatch()" class="form-control validate">
                                                    <label data-error="Mật khẩu nhập lại không chính xác"
                                                           data-success="right" for="repassword">Nhập
                                                        lại mật khẩu mới</label>
                                                </div>
                                            </div>
                                        </div>
                                        <!-- Grid row -->
                                        <div class="text-center mt-4">
                                            <input type="submit" class="btn btn-default ">
                                        </div>
                                    </form>
                                </div>

                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

</main>
<content tag="local_script">


    <script src="/js/admin/form.js"></script>
</content>
</body>

</html>

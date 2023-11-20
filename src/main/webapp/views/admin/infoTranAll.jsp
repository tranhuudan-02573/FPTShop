<%@ page import="vn.edu.hcmuaf.fit.until.SessionUntil" %>
<%@ page import="vn.edu.hcmuaf.fit.constant.Variable" %>
<%@ page import="vn.edu.hcmuaf.fit.api.users.User" %>
<%@ page import="java.util.List" %>
<%@ page import="vn.edu.hcmuaf.fit.api.brands.Brand" %>
<%@ page import="vn.edu.hcmuaf.fit.helper.format.FormatTime" %>
<%@ page import="vn.edu.hcmuaf.fit.config.transport.UTransport" %>
<%@ page import="vn.edu.hcmuaf.fit.api.transport.TransportModel" %>
<%@ page import="vn.edu.hcmuaf.fit.api.transport.TransportDAO" %>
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
<% List<String> errors = (List<String>) request.getAttribute("errors");

    String name = (String) request.getAttribute("name");
    String password = (String) request.getAttribute("pass");
%>
<div class="modal fade" id="modal_show" tabindex="-1" role="dialog" aria-labelledby="myModalLabel"
     aria-hidden="true">
    <div class="modal-dialog modal-notify modal-warning" role="document">
        <!--Content-->
        <div class="modal-content">
            <!--Header-->
            <div class="modal-header">
                <p class="heading lead text-uppercase">Đăng ký tài khoản vận chuyển</p>

                <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                    <span aria-hidden="true" class="white-text">&times;</span>
                </button>
            </div>
            <form id="form" action="/admin/transport/register" method="post" onsubmit="return checkPasswordMatch()">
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
                <div class="modal-body">
                    <table class="table table-hover border">
                        <thead>

                        </thead>
                        <tbody>
                        <tr>
                            <th>
                                <label data-error="error" data-success="right" for="input-char-counter1"> name</label>
                            </th>
                            <td>
                                <div class="md-form m-0">
                                    <input id="input-char-counter1" type="text" name="name"
                                           pattern="^([a-zA-Z]+\s){1,}[a-zA-Z]+$"
                                           title="tên phải 2 cụm trở lên"
                                           required value="<%=name!=null?name:""%>"
                                           class="form-control validate m-0 ">
                                </div>
                            </td>
                        </tr>

                        <tr>
                            <th><label data-error="error" data-success="right" for="input-char-counter4">Email</label>
                            </th>
                            <td>
                                <div class="md-form m-0"><input id="input-char-counter4" name="email" type="email"
                                                                required
                                                                class="form-control validate m-0">
                                </div>
                            </td>
                        </tr>
                        <tr>
                            <th><label data-error="error" data-success="right" for="password">mật khẩu</label></th>
                            <td>
                                <div class="md-form m-0"><input id="password" name="password" type="password"
                                                                required value="<%=password!=null?password:""%>"
                                                                pattern="^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$"
                                                                title="Password must be at least 8 characters long and contain at least one uppercase letter, one lowercase letter, one number, and one special character (@$!%*?&)"
                                                                class="form-control validate m-0">
                                </div>
                            </td>
                        </tr>
                        <tr>
                            <th><label data-error="Mật khẩu nhập lại không chính xác" data-success="right"
                                       for="repassword">Nhập
                                lại mật
                                khẩu</label></th>
                            <td>
                                <div class="md-form m-0"><input id="repassword" name="repassword" type="password"
                                                                class="form-control validate m-0 "
                                                                pattern="^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$"
                                                                title="Password must be at least 8 characters long and contain at least one uppercase letter, one lowercase letter, one number, and one special character (@$!%*?&)"
                                                                onblur="checkPasswordMatch()"
                                                                required>
                                </div>
                            </td>
                        </tr>
                        </tbody>
                    </table>
                </div>
                <div class="modal-footer justify-content-center">
                    <button type="submit"
                            class="btn btn-warning text-uppercase  ">đăng ký
                    </button>
                    <button type="button" class="btn btn-outline-warning waves-effect text-uppercase  "
                            data-dismiss="modal">Hủy
                    </button>
                </div>
            </form>
            <!--Footer-->

        </div>
        <!--/.Content-->
    </div>
</div>
<!--/.Double navigation-->
<main class="mt-1">
    <%
        List<TransportModel> transportModels =   TransportDAO.getInstance().list("", TransportModel.class, null, null, null, null);
    %>
    <div class="container-fluid panel-scroll">

        <div id="container">
            <div class="row col col-12 col-sm-12 col-md-12 col-lg-12 ml-auto mr-auto float-none pl-1 pr-0">
                <div class="col col-12 p-0">
                    <div class="card card-cascade narrower ml-2 mr-2 mb-1 ">
                        <div class="view view-cascade gradient-card-header blue-gradient   ">
                            <div class="text-center w-100 text-uppercase"> DANH SÁCH TÀI KHOẢN VẬN CHUYỂN</div>
                            <button id="btn_show" type="button"
                                    class="btn btn-outline-white btn-rounded btn-sm px-2">
                                <i class="fa-solid fa-plus"></i>
                            </button>
                        </div>

                        <div class="card-body">
                            <div class="row w-100 mx-auto">
                                <%

                                    for (TransportModel tran : transportModels
                                    ) {
                                %>
                                <div class="col-4 p-4">
                                    <div class="custom-control custom-switch">
                                        <div class="form-check form-check-inline">
                                            <input type="radio" value="<%=tran.getId()%>"
                                                   class="form-check-input"
                                                   id="customSwitches-<%=tran.getId()%>"
                                                   name="gender" value="true" <%=tran.getActive()?"checked":""%>
                                            >
                                            <label class="form-check-label"
                                                   for="customSwitches-<%=tran.getId()%>"><%=tran.getEmail()%>
                                            </label>
                                        </div>
                                    </div>
                                </div>
                                <%}%>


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
    <script>
        $(document).ready(function () {

            $('.mdb-select').materialSelect();

            // SideNav Initialization

            $('#tableData').DataTable();

            $(".form-check-input").on('change', function (e) {
                let id = $(this).val();
                console.log(id)
                let data2 = {
                    id: id
                }
                $.ajax({
                    url: "/api/change-tran",
                    type: "POST",
                    data: data2,
                    success: function (data) {
                        window.location.reload()
                    },
                    error: function (e) {
                        toastr.error("Lỗi hệ thống");
                    }
                })
            })

        })
    </script>
</content>
</body>

</html>

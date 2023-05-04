<%@ page import="vn.edu.hcmuaf.fit.controller.api.users.User" %>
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

<body>

<main>

    <%

        User user = (User) request.getSession().getAttribute("user");
    %>
    <div class="container">
        <section class="py-5">
            <div class="row justify-content-md-center">
                <div class="col-xl-6 p-4 ">


                    <div class="card">
                        <div class="card-header text-white text-center bg-danger text-uppercase font-weight-bold ">
                            <h4 class="mt-2"> reset mật khẩu tài khoản đi <%=user.getName()%>
                            </h4>
                        </div>
                        <c:if test="${requestScope.err != null}">
                            <div>
                                <p style="color: red;text-align: center;padding-top: 19px;margin: 0;font-size: 18px;">${requestScope.err}</p>
                            </div>
                        </c:if>
                        <div class="card-body">
                            <!-- Header -->
                            <!-- Body -->
                            <form action="/pass" method="post">
                                <input hidden name="email" value="<%=user.getEmail()%>">
                                <div class="md-form mb-4">
                                    <i class="fas fa-lock prefix text-danger"></i>
                                    <input type="password" name="pass" id="pass" class="form-control validate" required>
                                    <label data-error="wrong" data-success="right" for="pass">Mật khẩu mới</label>
                                </div>

                                <div class="md-form mb-4">
                                    <i class="fa-solid fa-repeat prefix text-danger"></i>
                                    <input type="password" name="repass" id="repass" class="form-control validate "
                                           required>
                                    <label data-error="wrong" data-success="right" for="repass">Nhập lại mật
                                        khẩu</label>
                                </div>

                                <div class=" d-flex justify-content-between align-items-center">
											<span>Đăng nhập bằng tài khoản khác? <a href="/logout"
                                                                                    class="text-danger">Đăng nhập</a></span>
                                    <button type="submit" id="btn-reset" class="btn btn-danger waves-effect">cập nhật
                                    </button>
                                </div>
                            </form>
                        </div>
                    </div>


                </div>

            </div>

        </section>
    </div>
</main>
<content tag="local_script">
    <script>
        $(document).ready(function () {
            $('#btn-reset').click(function () {
                if ($('#pass').val() !== $('#repass').val()) {
                    $('#repass').addClass('invalid');
                    $('#form-register form').attr('onsubmit', 'return false');
                } else
                    $('#form-register form').attr('onsubmit', 'return true');
            });
        });</script>

</content>

</body>


</html>

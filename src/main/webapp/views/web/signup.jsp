<%@ page import="vn.edu.hcmuaf.fit.controller.api.users.User" %>
<%@ page import="vn.edu.hcmuaf.fit.until.SessionUntil" %>
<%@ page import="vn.edu.hcmuaf.fit.constant.Variable" %>
<%@ page import="java.util.Map" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.ArrayList" %>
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
<div class="container ">
    <%
<<<<<<< Updated upstream
=======

        List<String> errors = (List<String>) request.getAttribute("errors");
>>>>>>> Stashed changes

        List<String> errors = (List<String>) request.getAttribute("errors");

        String name = (String) request.getAttribute("name");
        String address = (String) request.getAttribute("address");
        String email = (String) request.getAttribute("email");
        String phone = (String) request.getAttribute("phone");
    %>
    <section class="my-5 ">

        <div class="row justify-content-center">

            <div class="col-xl-6 p-4 ">

                <div class="card" id="form-register">
<<<<<<< Updated upstream
                    <form action="/register-handle" method="post" onsubmit="return checkPasswordMatch()">
                        <div class="card-header text-white text-center bg-danger text-uppercase font-weight-bold ">
                            <h4 class="mt-2"> đăng ký tài khoản</h4>
                        </div>
                        <%

                            if (errors != null && !errors.isEmpty()) { %>
=======
                    <form action="/register-handle" method="post" id="form" >
                        <div class="card-header text-white text-center bg-danger text-uppercase font-weight-bold ">
                            <h4 class="mt-2"> đăng ký tài khoản</h4>
                        </div>
                        <% if (errors != null && !errors.isEmpty()) { %>
>>>>>>> Stashed changes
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
                        <div class="card-body">
                            <div class="md-form mb-5">
                                <i class="fas fa-user prefix text-danger"></i>
                                <input type="text" id="name" name="name" class="form-control validate "
<<<<<<< Updated upstream
                                       style="text-transform: capitalize"
                                       value="<%=(name!=null)?name:""%>" required
                                       pattern="^([a-zA-Z]+\s){1,}[a-zA-Z]+$"
                                       title="tên phải 2 cụm trở lên">
                                <label data-error="wrong" data-success="right" for="name">Họ và tên</label>
=======
                                       value="<%=(name!=null)?name:""%>" required
                                       pattern="^[A-Z][a-z]*( [A-Z][a-z]*){1,2}$" title="tên phải 2 cụm trở lên">
                                <label data-success="right" for="name">Họ và tên</label>
>>>>>>> Stashed changes
                            </div>

                            <div class="md-form mb-5">
                                <i class="fa-solid fa-phone prefix text-danger"></i>
                                <input type="text" id="phone" name="phone" value="<%=(phone!=null)?phone:""%>"
                                       class="form-control validate" required pattern="^0\d{9}$"
                                       title="số điện thoại phải bắt đầu là 0 và có 10 chữ số">
<<<<<<< Updated upstream
                                <label data-error="error" data-success="right" for="phone">Số điện thoại</label>
=======
                                <label data-success="right" for="phone">Số điện thoại</label>
>>>>>>> Stashed changes
                            </div>
                            <div class="md-form mb-5">
                                <i class="fa-solid fa-address-card prefix text-danger"></i>
                                <input type="text" id="address" name="address" value="<%=(address!=null)?address:""%>"
                                       class="form-control validate" required>
                                <label data-error="error" data-success="right" for="address">Địa chỉ</label>

                            </div>

                            <!-- Material input -->
                            <div class="md-form">
                                <i class="fas fa-envelope prefix text-danger"></i>
                                <input type="email" id="email" name="email" class="form-control validate"
                                       value="<%=(email!=null)?email:""%>"
                                       required>

                                <label type="email" for="email" data-error="wrong" data-success="right">Email</label>
                            </div>

                            <div class="md-form mb-4">
                                <i class="fas fa-lock prefix text-danger"></i>
<<<<<<< Updated upstream
                                <input id="password" type="password" name="pass" class="form-control validate"
=======
                                <input id="password" type="password"  name="pass" class="form-control validate"
>>>>>>> Stashed changes
                                       required
                                       pattern="^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$"
                                       title="Password must be at least 8 characters long and contain at least one uppercase letter, one lowercase letter, one number, and one special character (@$!%*?&)"
                                >
                                <label data-error="wrong" data-success="right" for="password">Mật khẩu</label>

                            </div>
                            <div class="md-form mb-4">
                                <i class="fa-solid fa-repeat prefix text-danger"></i>
<<<<<<< Updated upstream
                                <input id="repassword" type="password" name="repass"
=======
                                <input id="repassword" type="password"  name="repass"
>>>>>>> Stashed changes
                                       class="form-control validate "
                                       pattern="^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$"
                                       title="Password must be at least 8 characters long and contain at least one uppercase letter, one lowercase letter, one number, and one special character (@$!%*?&)"
                                       onblur="checkPasswordMatch()"
                                       required>
<<<<<<< Updated upstream
                                <label data-error="Mật khẩu nhập lại không chính xác" data-success="right"
                                       for="repassword">Nhập
=======
                                <label data-error="Mật khẩu nhập lại không chính xác" data-success="right" for="repassword">Nhập
>>>>>>> Stashed changes
                                    lại mật
                                    khẩu</label>
                            </div>


                        </div>
                        <div class="card-footer">
                            <div class="d-flex justify-content-between">
                            </div>
                            <div class=" d-flex justify-content-between align-items-center">
											<span>Bạn đã có tài khoản? <a href="/home#show"
                                                                          target="_parent"
                                                                          class="text-danger">Đăng nhập</a></span>
                                <button type="submit" class="btn btn-danger waves-effect" id="btn-register">
                                    Đăng ký
                                </button>
                            </div>
                        </div>
                    </form>
                </div>
            </div>
        </div>


    </section>

</div>

</main>

<<<<<<< Updated upstream
=======
<content tag="local_script">
    <script>
        function checkPasswordMatch() {
            var password = document.getElementById("password").value;
            var repassword = document.getElementById("repassword").value;
            var errorDiv = document.getElementById("password-error");
            if (password != repassword) {
                errorDiv.innerHTML = "Passwords do not match";
            } else {
                errorDiv.innerHTML = "";
            }
        }

    </script>

</content>
>>>>>>> Stashed changes
</body>

</html>

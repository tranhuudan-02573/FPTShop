<%@ page import="java.util.List" %>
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
<%
    List<String> errors = (List<String>) request.getAttribute("errors");
%>
<main>
    <div class="container">
        <section class="py-5">
            <div class="row justify-content-md-center">
                <div class="col-xl-6 p-4 ">


                    <div class="card">
                        <div class="card-header text-white text-center bg-danger text-uppercase font-weight-bold ">
                            <h4 class="mt-2"> reset mật khẩu tài khoản</h4>
                        </div>

                        <div class="card-body">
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
                            <form action="/reset-pass" method="post" onsubmit="return checkPasswordMatch()">
                                <div class="md-form">
                                    <i class="fas fa-envelope prefix text-danger"></i>
                                    <input type="email" name="email" id="email" class="form-control validate" required
                                           value="">
                                    <label for="email" data-error="wrong" data-success="right">Email</label>
                                </div>

                                <div class="md-form mb-4">
                                    <i class="fas fa-lock prefix text-danger"></i>
                                    <input type="password" name="pass" id="password" class="form-control validate"
                                           required
                                           pattern="^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$"
                                           title="Password must be at least 8 characters long and contain at least one uppercase letter, one lowercase letter, one number, and one special character (@$!%*?&)"
                                           value=""
                                    >
                                    <label data-error="wrong" data-success="right" for="password">Mật khẩu mới</label>
                                </div>

                                <div class="md-form mb-4">
                                    <i class="fa-solid fa-repeat prefix text-danger"></i>
                                    <input type="password" name="repass" id="repassword" class="form-control validate "
                                           required
                                           pattern="^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$"
                                           value=""
                                           onblur="checkPasswordMatch()"
                                           title="Password must be at least 8 characters long and contain at least one uppercase letter, one lowercase letter, one number, and one special character (@$!%*?&)"
                                    >
                                    <label data-error="Mật khẩu nhập lại không chính xác" data-success="right"
                                           for="repassword">Nhập lại mật
                                        khẩu mới</label>
                                </div>

                                <div class=" d-flex justify-content-between align-items-center">
											<span>Đăng nhập bằng tài khoản khác? <a href="/home#show"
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

</content>

</body>


</html>

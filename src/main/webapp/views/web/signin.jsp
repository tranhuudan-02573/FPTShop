<%@ page import="vn.edu.hcmuaf.fit.api.users.User" %>
<%@ page import="vn.edu.hcmuaf.fit.until.SessionUntil" %>
<%@ page import="vn.edu.hcmuaf.fit.constant.Variable" %>
<%@ page import="vn.edu.hcmuaf.fit.api.socialAccount.SocialAccount" %>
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
<div class="container ">
    <%
        String id = (String) request.getAttribute("id");
        List<String> errors = (List<String>) request.getAttribute("errors");
        String address = (String) request.getAttribute("address");
        String phone = (String) request.getAttribute("phone");
    %>
    <section class="my-5 ">

        <div class="row justify-content-center">

            <div class="col-xl-6 p-4 ">

                <div class="card" id="form-register">
                    <form action="/signup-google" method="post">
                        <input hidden name="id" value="<%=id%>"/>
                        <div class="card-header text-white text-center bg-danger text-uppercase font-weight-bold ">
                            <h4 class="mt-2"> Xin chào bạn
                            </h4>
                        </div>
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
                        <div class="card-body">

                            <div class="md-form mb-5">
                                <i class="fa-solid fa-phone prefix text-danger"></i>
                                <input type="text" id="phone" name="phone"
                                       class="form-control validate" value="<%=(phone!=null)?phone:""%>"
                                       required pattern="^0\d{9}$"
                                       title="số điện thoại phải bắt đầu là 0 và có 10 chữ số">
                                <label data-error="error" data-success="right" for="phone">Số điện thoại</label>
                            </div>
                            <div class="md-form mb-5">
                                <i class="fa-solid fa-address-card prefix text-danger"></i>
                                <input type="text" value="<%=address!=null?address:""%>" id="address" name="address"
                                       class="form-control validate" required>
                                <label data-error="error" data-success="right" for="address">Địa chỉ</label>

                            </div>


                        </div>
                        <div class="card-footer">
                            <div class=" d-flex justify-content-between align-items-center">
											<span>Bạn đã có tài khoản? <a href="/home#show"
                                                                          target="_parent"
                                                                          class="text-danger">Đăng nhập</a></span>
                                <button type="submit" class="btn btn-danger waves-effect" id="btn-register">
                                    Tiếp tục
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

<content tag="local_script">

</content>
</body>

</html>

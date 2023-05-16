<%@ page import="vn.edu.hcmuaf.fit.until.SessionUntil" %>
<%@ page import="vn.edu.hcmuaf.fit.constant.Variable" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.users.User" %>
<%@ page import="java.util.List" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.brands.Brand" %>
<%@ page import="vn.edu.hcmuaf.fit.helper.FormatTime" %>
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
        User user = (User) SessionUntil.get(request, Variable.Global.ADMIN.toString());

    %>
    <div class="container-fluid panel-scroll">

        <div id="container">
            <div class="row col col-12 col-sm-12 col-md-12 col-lg-12 ml-auto mr-auto float-none pl-1 pr-0">
                <div class="col col-12 p-0">
                    <div class="card card-cascade narrower ml-2 mr-2 mb-1 ">
                        <div class="view view-cascade gradient-card-header blue-gradient   ">
                            <div class="text-center w-100 text-uppercase"> THÔNG TIN CÁ NHÂN</div>
                        </div>

                        <div class="card-body">
                            <div class="row w-100 mx-auto">
                                <div class="col-12">
                                    <div class="rounded-full border-solid border-4 border-blue-400 w-[200px] h-[200px] overflow-hidden">
                                        <img width="50" height="50" src='<%=(user.getAvatar()!=null && !user.getAvatar().equals(
                                                ""))?user.getAvatar():"/assets/images/no-image.png"%>' id="avatar"
                                             class="w-full h-full align-middle"/>
                                        <div class="absolute top-5 right-2">
                                            <div class="p-1 bg-white shadow-sm rounded-full border-solid border-2 border-white cursor-pointer">
                                                <label for="image-avatar-upload" class="cursor-pointer">
                                                    <svg class="w-6 h-6" fill="none" stroke="currentColor"
                                                         viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                                                        <path stroke-linecap="round" stroke-linejoin="round"
                                                              stroke-width="2"
                                                              d="M15.232 5.232l3.536 3.536m-2.036-5.036a2.5 2.5 0 113.536 3.536L6.5 21.036H3v-3.572L16.732 3.732z"></path>
                                                    </svg>
                                                </label>
                                            </div>
                                        </div>
                                        <form enctype="multipart/form-data" id="form-avatar">
                                            <div class="avatar-edit" style="display: block">
                                                <input type='file' id="image-avatar-upload" accept=".png, .jpg, .jpeg"
                                                       name="avatar"/>
                                            </div>
                                        </form>
                                        <button type="button" id="buttonSaveAvatar"
                                                class="flex items-center text-white bg-green-700 hover:bg-blue-800 focus:ring-4 focus:ring-blue-300 font-medium rounded-lg text-sm px-3 py-2 text-center mr-2 mb-2">
                                            <span class="text-md">Save</span>
                                        </button>
                                        <button type="button" id="buttonCancelAvatar"
                                                class="flex items-center text-white bg-gray-700 hover:bg-blue-800 focus:ring-4 focus:ring-blue-300 font-medium rounded-lg text-sm px-3 py-2 text-center mr-2 mb-2">
                                            <span class="text-md">Cancel</span>
                                        </button>
                                    </div>

                                    <form action="/admin/info/update" method="post">
                                        <!-- Grid row -->
                                        <div class="form-row">
                                            <!-- Grid column -->
                                            <div class="col-md-6">
                                                <!-- Material input -->
                                                <div class="md-form form-group">
                                                    <input type="text" name="phone "
                                                           value="<%=user.getPhone()%>"
                                                           required pattern="^0\d{9}$"
                                                           title="số điện thoại phải bắt đầu là 0 và có 10 chữ số"
                                                           class="form-control validate" id="phone">
                                                    <label data-error="wrong" data-success="right" for="phone">Số điện
                                                        thoại</label>
                                                </div>
                                            </div>
                                            <div class="col-md-6">
                                                <!-- Material input -->
                                                <div class="md-form form-group">
                                                    <input type="text" class="form-control validate"
                                                           required
                                                           pattern="^([a-zA-Z]+\s){1,}[a-zA-Z]+$"
                                                           title="tên phải 2 cụm trở lên"
                                                           value="<%=(user.getName()!=null)?user.getName():""%>"
                                                           name="name" id="name">
                                                    <label data-error="wrong" data-success="right"
                                                           for="name">Tên</label>
                                                </div>
                                            </div>
                                            <div class="col-md-6">
                                                <!-- Material input -->
                                                <div class="md-form form-group">
                                                    <input type="text" class="form-control validate" name="address"
                                                           value="<%=(user.getAddress()!=null)?user.getAddress():""%>"
                                                           required id="address">
                                                    <label data-error="wrong" data-success="right" for="address">Địa
                                                        chỉ</label>
                                                </div>
                                            </div>
                                            <div class="col-md-6">
                                                <!-- Material input -->
                                                <div class="md-form form-group">
                                                    <input type="text" class="form-control validate" name="email"
                                                           required
                                                           value="<%=(user.getEmail()!=null)?user.getEmail():""%>"
                                                           id="email">
                                                    <label data-error="wrong" data-success="right"
                                                           for="email">Email</label>
                                                </div>
                                            </div>

                                            <div class="col-md-4 my-2">
                                                <h6>Gới tính</h6>
                                                <div class="form-check form-check-inline">
                                                    <input type="radio" data-value-type="number"
                                                           class="form-check-input validate" <%=(user.isGender())?"checked":""%>
                                                           id="gender" value="1"
                                                           name="gender">
                                                    <label data-error="wrong" data-success="right"
                                                           class="form-check-label" for="gender">Nam </label>
                                                </div>

                                                <!-- Material inline 2 -->
                                                <div class="form-check form-check-inline">
                                                    <input type="radio" data-value-type="number"
                                                           class="form-check-input validate" <%=(!user.isGender())?"checked":""%>
                                                           id="gender2" value="1"
                                                           name="gender">
                                                    <label data-error="wrong" data-success="right"
                                                           class="form-check-label" for="gender2">Nữ</label>
                                                </div>
                                            </div>

                                            <div class="col-md-2 my-2">
                                                <h6>Hoạt động</h6>
                                                <!-- Material checked -->
                                                <div class="switch">
                                                    <label>
                                                        Off
                                                        <input required type="checkbox" name="enable" checked>
                                                        <span class="lever"></span> On
                                                    </label>
                                                </div>
                                            </div>
                                            <div class="col-md-2 my-2">
                                                <h6>Ngày sinh</h6>
                                                <!-- Material checked -->
                                                <input placeholder="Select date"
                                                       required
                                                       name="birthD"
                                                       id="birthD"
                                                       type="date"
                                                       class="form-control" autocomplete="false">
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
    <script>
        $(document).ready(function () {

            $('.mdb-select').materialSelect();

            var currenAvatar = $("#avatar").attr("src")
            var file;
            $("#image-avatar-upload").on('change', function (e) {
                if (file) {
                    URL.revokeObjectURL(file.preview);
                }
                file = e.target.files[0];
                file.preview = URL.createObjectURL(file);
                $("#avatar").attr("src", file.preview);
                $("#buttonHandleAvatarContainer").removeClass("hidden")
            })

            $("#buttonSaveAvatar").on('click', function () {
                console.log('dán')
                $.ajax({
                    method: "POST",
                    url: "/admin/users/edit-avatar",
                    miniType: "multipart/form-data",
                    data: new FormData(document.getElementById("form-avatar")),
                    cache: false,
                    contentType: false,
                    processData: false,
                }).done(function (data) {
                    console.log(data)
                    URL.revokeObjectURL(file.preview);
                    $("#avatar").attr("src", data?.avatar)
                    $("#buttonHandleAvatarContainer").addClass("hidden")
                })

            })

            $("#buttonCancelAvatar").on('click', function () {
                $("#avatar").attr("src", currenAvatar)
                $("#buttonHandleAvatarContainer").addClass("hidden")
                URL.revokeObjectURL(file.preview);
            })

            window.onbeforeunload = function (e) {
                URL.revokeObjectURL(file.preview);
            };

            // SideNav Initialization

            $('#tableData').DataTable();


        })
    </script>
</content>
</body>

</html>

<%@ page import="vn.edu.hcmuaf.fit.until.SessionUntil" %>
<%@ page import="vn.edu.hcmuaf.fit.constant.Variable" %>
<%@ page import="vn.edu.hcmuaf.fit.api.users.User" %>
<%@ page import="java.util.List" %>
<%@ page import="vn.edu.hcmuaf.fit.api.brands.Brand" %>
<%@ page import="vn.edu.hcmuaf.fit.helper.format.FormatTime" %>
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

        List<String> errors = (List<String>) request.getAttribute("errors2");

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
                                    <div class="rounded-full border-solid border-4 border-blue-400 w-[200px] h-[200px] overflow-hidden mb-5 ">
                                        <img width="150" height="150" src='<%=(user.getAvatar()!=null && !user.getAvatar().equals(
                                                ""))?user.getAvatar():"https://dt9ll72pcjxgj.cloudfront.net/common/avatar1.png"%>'
                                             id="avatar"
                                             class="w-full h-full align-middle img-fluid"/>
                                        <form class="md-form" enctype="multipart/form-data" id="form-avatar">
                                            <div class="file-field">
                                                <div class="btn btn-primary btn-sm float-left">
                                                    <span>Choose file</span>
                                                    <input type="file" id="image-avatar-upload"
                                                           accept=".png, .jpg, .jpeg"
                                                           name="avatar">
                                                </div>
                                                <div class="file-path-wrapper">
                                                    <input id="file_input" class="file-path validate"
                                                           value="<%=user.getAvatar()%>"
                                                           type="text"
                                                           placeholder="Upload your file">
                                                </div>
                                            </div>
                                        </form>

                                        <button type="button" id="buttonSaveAvatar"
                                                class="btn btn-success btn-sm mr-2 mb-2">
                                            <span class="text-md">Save</span>
                                        </button>
                                        <button type="button" id="buttonCancelAvatar"
                                                class="btn btn-secondary btn-sm mr-2 mb-2">
                                            <span class="text-md">Cancel</span>
                                        </button>

                                    </div>

                                    <%

                                        if (errors != null && !errors.isEmpty()) { %>
                                    <div class="alert alert-warning alert-dismissible fade show" role="alert">
                                        <% for (String error : errors) { %> <strong><%= error %>
                                    </strong> <br> <% } %>
                                        <button type="button" class="close" data-dismiss="alert"
                                                aria-label="Close">
                                            <span aria-hidden="true">&times;</span>
                                        </button>
                                    </div>
                                    <%
                                        }

                                    %>
                                    <form action="/admin/info/update" method="POST">
                                        <!-- Grid row -->
                                        <div class="form-row">

                                            <!-- Grid column -->
                                            <div class="col-md-6">
                                                <!-- Material input -->
                                                <div class="md-form form-group">
                                                    <input type="text" name="phone"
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
                                                           id="gender" value="true"
                                                           name="gender">
                                                    <label data-error="wrong" data-success="right"
                                                           class="form-check-label" for="gender">Nam </label>
                                                </div>

                                                <!-- Material inline 2 -->
                                                <div class="form-check form-check-inline">
                                                    <input type="radio" data-value-type="number"
                                                           class="form-check-input validate" <%=(!user.isGender())?"checked":""%>
                                                           id="gender2" value="false"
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
                                                        <input required type="checkbox" value="true" name="enable"
                                                               checked>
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
                                                       value="<%=FormatTime.format(user.getBirthD(),false)%>"
                                                       type="date"
                                                       class="form-control" autocomplete="false">
                                            </div>

                                        </div>
                                        <!-- Grid row -->
                                        <div class="text-center mt-4">
                                            <button type="submit" class="btn btn-default "> Save</button>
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

            var currentAvatar = $("#avatar").attr("src");
            var fileInput = document.getElementById('image-avatar-upload');
            var fileI = document.getElementById("file_input");
            var previewImage = document.getElementById('avatar');
            var buttonHandleAvatarContainer = $("#buttonHandleAvatarContainer");
            var file;

            fileInput.addEventListener('change', function (e) {
                if (file) {
                    URL.revokeObjectURL(file.preview);
                }

                file = e.target.files[0];
                file.preview = URL.createObjectURL(file);

                previewImage.src = file.preview;
                previewImage.style.display = 'block';

                buttonHandleAvatarContainer.removeClass("hidden");
            });

            $("#buttonSaveAvatar").on('click', function () {
                console.log(file)
                var formData = new FormData();
                formData.append('avatar', file);
                console.log(formData)
                $.ajax({
                    method: "POST",
                    url: "/admin/users/edit-avatar",
                    miniType: "multipart/form-data",
                    cache: false,
                    contentType: false,
                    processData: false,
                    data: formData,
                }).done(function (data) {
                    console.log(data);

                    URL.revokeObjectURL(file.preview);
                    previewImage.src = data;

                    buttonHandleAvatarContainer.addClass("hidden");
                });
            });

            $("#buttonCancelAvatar").on('click', function () {
                previewImage.src = currentAvatar;
                buttonHandleAvatarContainer.addClass("hidden");
                URL.revokeObjectURL(file.preview);
            });

            window.onbeforeunload = function () {
                URL.revokeObjectURL(file.preview);
            };


            // SideNav Initialization

            $('#tableData').DataTable();


        })
    </script>
</content>
</body>

</html>

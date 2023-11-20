<%@ page import="vn.edu.hcmuaf.fit.api.users.User" %>
<%@ page import="java.util.List" %>
<%@ page import="vn.edu.hcmuaf.fit.api.brands.Brand" %>
<%@ page import="vn.edu.hcmuaf.fit.api.caps.Cap" %>
<%@ page import="vn.edu.hcmuaf.fit.api.models.Model" %>
<%@ page import="vn.edu.hcmuaf.fit.until.SessionUntil" %>
<%@ page import="vn.edu.hcmuaf.fit.constant.Variable" %>
<%@ page import="vn.edu.hcmuaf.fit.helper.format.FormatTime" %>
<%@ page import="vn.edu.hcmuaf.fit.api.users.UserDAO" %>
<%@ page import="vn.edu.hcmuaf.fit.api.socialAccount.SocialAccount" %>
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

<!--Double navigation-->
<%
    List<User> users =   UserDAO.getInstance().list(" and (isDelete = 0 or isDelete is null) and permission ='USER'", User.class, null, null, null, null);

    User user = (User) SessionUntil.get(request, Variable.Global.ADMIN.toString());

%>

<!-- Central Modal Medium Success -->
<div class="modal fade" id="modal_show" tabindex="-1" role="dialog" aria-labelledby="myModalLabel"
     aria-hidden="true">
    <div class="modal-dialog modal-notify modal-warning" role="document">
        <!--Content-->
        <div class="modal-content">
            <!--Header-->
            <div class="modal-header">
                <p class="heading lead text-uppercase">thêm người dùng</p>

                <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                    <span aria-hidden="true" class="white-text">&times;</span>
                </button>
            </div>
            <form id="form" onsubmit="return checkPasswordMatch()">
                <!--Body-->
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
                                           required
                                           class="form-control validate m-0 ">
                                </div>
                            </td>
                        </tr>

                        <tr>
                            <th><label data-error="error" data-success="right" for="input-char-counter2">Address</label>
                            </th>
                            <td>
                                <div class="md-form m-0">
                                    <input id="input-char-counter2" name="address" type="text"
                                           required
                                           class="form-control validate m-0">
                                </div>
                            </td>
                        </tr>
                        <tr>
                            <th>gender</th>
                            <td>

                                <div class="form-check form-check-inline">
                                    <input type="radio" class="form-check-input" id="nam"
                                           name="gender" data-value-type="number" value="1" checked>
                                    <label data-error="error" data-success="right" class="form-check-label" for="nam">Nam</label>
                                </div>

                                <!-- Material inline 3 -->
                                <div class="form-check form-check-inline">
                                    <input type="radio" class="form-check-input validate m-0" id="nu"
                                           name="gender" data-value-type="number" value="0">
                                    <label data-error="error" data-success="right" class="form-check-label"
                                           for="nu">Nữ</label>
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
                            <th><label data-error="error" data-success="right" for="input-char-counter5">Phone</label>
                            </th>
                            <td>
                                <div class="md-form m-0"><input id="input-char-counter5" name="phone" type="text"
                                                                required
                                                                pattern="^0\d{9}$"
                                                                title="số điện thoại phải bắt đầu là 0 và có 10 chữ số"
                                                                class="form-control validate m-0">
                                </div>
                            </td>
                        </tr>
                        <tr>
                            <th><label data-error="error" data-success="right" for="password">mật khẩu</label></th>
                            <td>
                                <div class="md-form m-0"><input id="password" name="password" type="password"
                                                                required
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
                                <div class="md-form m-0"><input id="repassword" type="password"
                                                                class="form-control validate m-0 "
                                                                pattern="^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$"
                                                                title="Password must be at least 8 characters long and contain at least one uppercase letter, one lowercase letter, one number, and one special character (@$!%*?&)"
                                                                onblur="checkPasswordMatch()"
                                                                required>
                                </div>
                            </td>
                        </tr>
                        <tr>
                            <th>active</th>
                            <td>
                                <div class="custom-control custom-switch">
                                    <input type="checkbox" name="active" data-value-type="number" value="1"
                                           data-unchecked-value="0" checked
                                           required
                                           class="custom-control-input validate m-0" id="customSwitches">
                                    <label data-error="error" data-success="right" class="custom-control-label"
                                           for="customSwitches"></label>
                                </div>
                            </td>
                        </tr>
                        <tr>
                            <th>enable</th>
                            <td>
                                <div class="custom-control custom-switch">
                                    <input type="checkbox" name="enable" data-value-type="number" value="1"
                                           data-unchecked-value="0" checked
                                           required
                                           class="custom-control-input validate m-0" id="customSwitches2">
                                    <label class="custom-control-label" for="customSwitches2"></label>
                                </div>
                            </td>
                        </tr>
                        <tr>
                            <th><label class="form-check-label" for="birthD">Ngày sinh</label></th>
                            <td>
                                <div class="md-outline  input-with-post-icon datepicker">
                                    <input placeholder="Select date"
                                           value=""
                                           required
                                           name="birthD"
                                           id="birthD"
                                           type="date"
                                           class="form-control validate m-0" autocomplete="false">
                                </div>

                            </td>
                        </tr>
                        </tbody>
                    </table>
                </div>
                <div class="modal-footer justify-content-center">
                    <button type="submit"
                            class="btn btn-warning text-uppercase">tạo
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
<main class="mt-1">
    <div class="container-fluid panel-scroll">

        <div id="container">
            <!-- Table with panel -->
            <div class="card card-cascade narrower">

                <!--Card image-->
                <div
                        class="view view-cascade gradient-card-header blue-gradient narrower py-2 mx-4 mb-3 d-flex justify-content-between align-items-center">

                    <div>
                        <button type="button" class="btn btn-outline-white btn-rounded btn-sm px-2">
                            <i class="fa-solid fa-arrow-left-long"></i>
                        </button>
                        <button type="button" class="btn btn-outline-white btn-rounded btn-sm px-2">
                            <i class="fa-solid fa-xmark"></i>
                        </button>
                    </div>

                    <a href="" class="white-text mx-3 text-uppercase ">danh sách người dùng</a>

                    <div>
                        <button type="button"
                                class="btn btn-outline-white btn-rounded btn-sm px-2">
                            <i class="fa-solid fa-rotate-left"></i>
                        </button>
                        <button id="btn_show" type="button"
                                class="btn btn-outline-white btn-rounded btn-sm px-2">
                            <i class="fa-solid fa-plus"></i>
                        </button>
                        <button type="button" id="exportjson" class="btn btn-outline-white btn-rounded btn-sm px-2">
                            <i class="fa-solid fa-file-arrow-down"></i>
                        </button>
                        <button type="button" id="exportcsv" class="btn btn-outline-white btn-rounded btn-sm px-2">
                            <i class="fa-solid fa-file-csv"></i>
                        </button>
                        <button type="button" id="exportpdf" class="btn btn-outline-white btn-rounded btn-sm px-2">
                            <i class="fa-solid fa-file-pdf"></i>
                        </button>
                    </div>

                </div>
                <!--/Card image-->

                <!-- Modal: modalCart -->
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
                                        <th>id</th>
                                        <td class="font-weight-normal align-left-10 detail-id"></td>
                                    </tr>
                                    <tr>
                                        <th>Name</th>
                                        <td class="font-weight-normal align-left-10 detail-name"></td>
                                    </tr>
                                    <tr>
                                        <th>Phone</th>
                                        <td class="font-weight-normal align-left-10 detail-phone"></td>
                                    </tr>
                                    <tr>
                                        <th>Address</th>
                                        <td class="font-weight-normal align-left-10 detail-addess"></td>
                                    </tr>
                                    <tr>
                                        <th>Gender</th>
                                        <td class="font-weight-normal align-left-10 detail-gender"></td>
                                    </tr>
                                    <tr>
                                        <th>email</th>
                                        <td class="font-weight-normal align-left-10 detail-email"></td>
                                    </tr>
                                    <tr>
                                        <th>Avatar</th>
                                        <td class="font-weight-normal align-left-10 detail-avatar"></td>
                                    </tr>
                                    <tr>
                                        <th>Created_at</th>
                                        <td class="font-weight-normal align-left-10 detail-created"></td>
                                    </tr>
                                    <tr>
                                        <th>Updated_at</th>
                                        <td class="font-weight-normal align-left-10 detail-updated"></td>
                                    </tr>
                                    <tr>
                                        <th>Active</th>
                                        <td class="font-weight-normal align-left-10 detail-active"></td>
                                    </tr>
                                    <tr>
                                        <th>enable</th>
                                        <td class="font-weight-normal align-left-10 detail-enable"></td>
                                    </tr>
                                    <tr>
                                        <th>Permission</th>
                                        <td class="font-weight-normal align-left-10 detail-permission"></td>
                                    </tr>
                                    <tr>
                                        <th>Method</th>
                                        <td class="font-weight-normal align-left-10 detail-permission"></td>
                                    </tr>
                                    <tr>
                                        <th>Tỉnh</th>
                                        <td class="font-weight-normal align-left-10 detail-tinh"></td>
                                    </tr>

                                    <tr>
                                        <th>Xã</th>
                                        <td class="font-weight-normal align-left-10 detail-xa"></td>
                                    </tr>

                                    <tr>
                                        <th>Huyện</th>
                                        <td class="font-weight-normal align-left-10 detail-huyen"></td>
                                    </tr>

                                    <tr>
                                        <th>Ngày sinh</th>
                                        <td class="font-weight-normal align-left-10 detail-bday"></td>
                                    </tr>
                                    <tr>
                                        <th>Provider</th>
                                        <td class="font-weight-normal align-left-10 detail-provider"></td>
                                    </tr>
                                    <tr>
                                        <th>Provider ID</th>
                                        <td class="font-weight-normal align-left-10 detail-provider-id"></td>
                                    </tr>
                                    <tr>
                                        <th>Ngày tạo tài khoản xã hội</th>
                                        <td class="font-weight-normal align-left-10 detail-social-created"></td>
                                    </tr>
                                    <tr>
                                        <th>Ngày cập nhật tài khoản xã hội</th>
                                        <td class="font-weight-normal align-left-10 detail-social-updated"></td>
                                    </tr>


                                    </tbody>
                                </table>

                            </div>
                            <!--Footer-->
                            <div class="modal-footer">
                                <button type="button" val="" class="btn btn-outline-default text-uppercase"
                                        id="delete">xóa
                                </button>
                                <a href="" id="edit" class="btn btn-default text-uppercase">chỉnh
                                    sửa</a>
                            </div>
                        </div>
                    </div>
                </div>
                <!-- Modal: modalCart -->
                <!--Modal: modalConfirmDelete-->
                <!--Modal: modalConfirmDelete-->
                <div class="px-4">

                    <div class="table-wrapper">
                        <!--Table-->
                        <table id="detail" class="table border table-hover mb-0">

                            <!--Table head-->
                            <thead>
                            <tr>
                                <th>
                                    <input class="form-check-input" type="checkbox" id="checkbox">
                                    <label class="form-check-label" for="checkbox" class="mr-2 label-table"></label>
                                </th>
                                <th class="th-sm">
                                    #
                                </th>
                                <th class="th-lg">
                                    name
                                </th>
                                <th class="th-lg">
                                    phone
                                </th>
                                <th class="th-lg">
                                    method
                                </th>
                                <th class="th-lg">

                                    updated_at
                                </th>
                                <th class="th-lg">

                                    action
                                </th>
                            </tr>
                            </thead>
                            <!--Table head-->

                            <!--Table body-->
                            <tbody>
                            <%
                                for (int i = 0; i < users.size(); i++
                                ) {

                            %>
                            <tr>
                                <th scope="row">
                                    <input class="form-check-input" name="check" type="checkbox" id="check-<%=i%>">
                                    <label class="form-check-label" for="check-<%=i%>" class="label-table"></label>
                                </th>
                                <td><%=i%>
                                </td>
                                <td><%=users.get(i).getName()%>
                                </td>
                                <td><%=users.get(i).getPhone()%>
                                </td>
                                <td><%=users.get(i).getMethod_pass() ? "PASS" : ""%>
                                    </br>
                                    <%
                                        List<SocialAccount> scs = users.get(i)._socialAccount();
                                        if (!scs.isEmpty()) {
                                            for (SocialAccount sc : scs
                                            ) {

                                    %>
                                    <%=sc.getProvider()%>
                                    </br>
                                    <%
                                            }
                                        }
                                    %>
                                </td>
                                <td><%=users.get(i).getUpdated_at()%>
                                </td>
                                <td>
                                    <a><i val="<%=users.get(i).getId()%>"
                                          class="fa-regular fa-eye"></i></a>
                                    <a href="/admin/manage/user/edit?id=<%=users.get(i).getId()%>"><i
                                            class="far fa-edit"></i></a>
                                    <a><i val="<%=users.get(i).getId()%>"
                                          class="far fa-trash-alt"></i></a>

                                </td>

                            </tr>
                            <%}%>
                            </tbody>
                            <!--Table body-->
                        </table>
                        <!--Table-->
                    </div>

                </div>

            </div>
            <!-- Table with panel -->
        </div>

    </div>
</main>
<content tag="local_script">
    <script src="/src/js/admin/form.js"></script>
    <script>
        $(document).ready(function () {
            $('form#form-add').submit(function (event) {
                event.preventDefault(); // Prevent the form from submitting via the browser
                var form = $(this);
                var j = {};
                j = form.serializeJSON();
                $.ajax({
                    type: 'POST', url: "/api/user",
                    data: j
                }).done(function (responseText) {
                    alert('thêm thành công')
                }).fail(function (jqXHR, status, error) {
                    if (jqXHR.status !== 500) {
                        warningAlert('Lỗi liệu lỗi');
                    } else warningAlert("Xảy ra lỗi. <br/>Vui lòng liên hệ Admin.");
                })
            });

            $(' tbody').on('click', 'i.fa-trash-alt ', function () {
                data = {
                    id: parseInt($(this).attr('val')),
                    deleted_by:<%=user.getId()%>
                }
                dele(data5, $(this), data, "/api/user");
            });


            $(' tbody').on('click', 'i.fa-eye', function () {
                view($(this).attr('val'));
            });


            function view(id) {
                $.ajax({
                    type: 'GET', url: "/api/user" + "?id=" + id

                }).done(function (responseText) {
                    $('#viewDetail').modal();
                    $('#viewDetail .detail-id').text(responseText.user.id);
                    $('#viewDetail .detail-name').text(responseText.user.name);
                    $('#viewDetail .detail-phone').text(responseText.user.phone);
                    $('#viewDetail .detail-address').text(responseText.user.address);
                    $('#viewDetail .detail-gender').html(responseText.user.gender ? '<i class="fa-solid fa-venus"></i>' : '<i class="fa-solid fa-mars"></i>');
                    $('#viewDetail .detail-email').text(responseText.user.email);
                    $('#viewDetail .detail-created').text(responseText.user.created_at);
                    $('#viewDetail .detail-updated').text(responseText.user.updated_at);
                    $('#viewDetail .detail-active').text(responseText.user.active ? 'Đang hoạt động' : 'Ngừng hoạt động');
                    $('#viewDetail .detail-enable').text(responseText.user.enable ? 'Kích hoạt' : 'Không kích hoạt');
                    $('#viewDetail .detail-permission').text(responseText.user.permission);
                    $('#viewDetail .detail-tinh').text(responseText.tinh);
                    $('#viewDetail .detail-xa').text(responseText.xa);
                    $('#viewDetail .detail-huyen').text(responseText.huyen);
                    $('#viewDetail .detail-bday').text(responseText.user.birthD);
                    $('#viewDetail #edit').attr('href', '/admin/manage/user/edit?id=' + responseText.user.id);
                    $('#viewDetail #delete').attr('val', responseText.user.id);
                    if (responseText.social_account) {
                        $('#viewDetail .detail-provider').text(responseText.social_account.provider);
                        $('#viewDetail .detail-provider-id').text(responseText.social_account.providerId);
                        $('#viewDetail .detail-social-created').text(responseText.social_account.created_at);
                        $('#viewDetail .detail-social-updated').text(responseText.social_account.updated_at);
                    } else {
                        $('#viewDetail .detail-provider').text("");
                        $('#viewDetail .detail-provider-id').text("");
                        $('#viewDetail .detail-social-created').text("");
                        $('#viewDetail .detail-social-updated').text("");
                    }
                }).fail(function (jqXHR, status, error) {
                    if (jqXHR.status !== 500) {
                        warningAlert('Lỗi liệu lỗi');
                    } else warningAlert("Xảy ra lỗi. <br/>Vui lòng liên hệ Admin.");
                })
            }

            var data5 = $('table#detail').DataTable({
                "scrollY": "100vh",
                "scrollCollapse": true,
                "paging": true,
                "pagingType": "full_numbers"
            });
            $('.dataTables_length').addClass('bs-select');

        })
    </script>
</content>
</body>

</html>

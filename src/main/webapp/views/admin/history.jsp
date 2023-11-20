<%@ page import="vn.edu.hcmuaf.fit.api.users.User" %>
<%@ page import="java.util.List" %>
<%@ page import="vn.edu.hcmuaf.fit.api.brands.Brand" %>
<%@ page import="vn.edu.hcmuaf.fit.api.caps.Cap" %>
<%@ page import="vn.edu.hcmuaf.fit.api.models.Model" %>
<%@ page import="vn.edu.hcmuaf.fit.until.SessionUntil" %>
<%@ page import="vn.edu.hcmuaf.fit.constant.Variable" %>
<%@ page import="vn.edu.hcmuaf.fit.helper.format.FormatTime" %>
<%@ page import="vn.edu.hcmuaf.fit.api.confirmationtoken.ConfirmationToken" %>
<%@ page import="vn.edu.hcmuaf.fit.api.historyLogin.HistoryLogin" %>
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
    List<HistoryLogin> users = (List<HistoryLogin>) request.getAttribute("list");

    User user = (User) SessionUntil.get(request, Variable.Global.ADMIN.toString());

%>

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

                    <a href="" class="white-text mx-3 text-uppercase ">danh sách Lịch sử đăng nhập người dùng</a>

                    <div>
                        <button type="button"
                                class="btn btn-outline-white btn-rounded btn-sm px-2">
                            <i class="fa-solid fa-rotate-left"></i>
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
                        <button type="button" id="delete-log-all" class="btn btn-outline-white btn-rounded btn-sm px-2">
                            <i class="fa-solid fa-trash-can"></i>
                        </button>
                    </div>

                </div>
                <!--/Card image-->

                <!-- Modal: modalCart -->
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
                                <th class="th-sm">
                                    action
                                </th>
                                <th class="th-lg">
                                    created
                                </th>
                                <th class="th-lg">
                                    updated_at
                                </th>
                                <th class="th-lg">
                                    device
                                </th>
                                <th class="th-lg">

                                    browser
                                </th>
                                <th class="th-lg">

                                    name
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
                                <td>
                                    <%if (users.get(i).getUpdated_at() != null) {%>
                                    <a><i val="<%=users.get(i).getId()%>"
                                          class="far fa-trash-alt"></i></a>
                                    <%}%>
                                </td>
                                <td><%=users.get(i).getCreated_at()%>
                                </td>
                                <td><%=users.get(i).getUpdated_at() != null ? users.get(i).getUpdated_at() : ""%>
                                </td>
                                <td><%=users.get(i).getDevice() != null ? users.get(i).getDevice() : ""%>
                                </td>
                                <td><%=users.get(i).getBrowser() != null ? users.get(i).getBrowser() : ""%>
                                </td>
                                <td><%=users.get(i)._user().getEmail()%>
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


            var data5 = $('table#detail').DataTable({
                "scrollY": "100vh",
                "scrollCollapse": true,
                "paging": true,
                "pagingType": "full_numbers"
            });
            $('.dataTables_length').addClass('bs-select');


            $('#delete-log-all').on('click', function () {
                Swal.fire({
                    title: 'Are you sure delete all?',
                    text: "You won't be able to revert this!",
                    icon: 'warning',
                    showCancelButton: true,
                    confirmButtonColor: '#3085d6',
                    cancelButtonColor: '#d33',
                    confirmButtonText: 'Yes, delete all it!'
                }).then((result) => {
                    if (result.value === true) {
                        $("div.loading").show();
                        $.ajax({
                            type: 'DELETE', url: "/api/history-login",
                            dataType: 'json',
                            contentType: 'application/json',
                            data: JSON.stringify({}),

                        }).done(function (responseText) {
                            Swal.fire({
                                title: ' add success',
                                icon: 'success',
                                confirmButtonColor: '#3085d6',
                                cancelButtonColor: '#d33',
                                confirmButtonText: 'OK',
                                allowOutsideClick: false,
                                allowEscapeKey: false,
                                allowEnterKey: false
                            }).then((result) => {
                                if (result.isConfirmed) {
                                    var url = window.location.href;
                                    window.location.href = url.replace("#show", "");
                                }
                            })
                        }).fail(function (jqXHR, status, error) {
                            if (jqXHR.status !== 500) {
                                warningAlert(jqXHR.responseText);
                            } else warningAlert("Xảy ra lỗi. <br/>Vui lòng liên hệ Admin để sửa lỗi.");
                        })

                    }
                })
            });
            $('tbody').on('click', 'i.fa-trash-alt ', function () {
                let data2 = {
                    id: $(this).attr('val')
                }
                let current = $(this);
                Swal.fire({
                    title: 'Are you sure?',
                    text: "You won't be able to revert this!",
                    icon: 'warning',
                    showCancelButton: true,
                    confirmButtonColor: '#3085d6',
                    cancelButtonColor: '#d33',
                    confirmButtonText: 'Yes, delete it!'
                }).then((result) => {
                    if (result.value === true) {
                        var row = data5.row(current.parents('tr'));
                        $.ajax({
                            type: 'DELETE', url: "/api/history-login",
                            dataType: 'json',
                            contentType: 'application/json',
                            data: JSON.stringify(data2),

                        }).done(function (responseText) {

                            Toast.fire({
                                icon: 'success',
                                title: '<p>xóa thành công </p>'
                            })

                            row.remove().draw();
                        }).fail(function (jqXHR, status, error) {
                            if (jqXHR.status !== 500) {
                                warningAlert(jqXHR.responseText);
                            } else warningAlert("Xảy ra lỗi. <br/>Vui lòng liên hệ Admin để sửa lỗi.");
                        })

                    }
                })
            });
        })
    </script>
</content>
</body>

</html>

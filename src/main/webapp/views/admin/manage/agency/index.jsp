<%@ page import="vn.edu.hcmuaf.fit.api.brands.Brand" %>
<%@ page import="java.util.List" %>
<%@ page import="vn.edu.hcmuaf.fit.api.promots.Promot" %>
<%@ page import="vn.edu.hcmuaf.fit.api.reviews.Review" %>
<%@ page import="vn.edu.hcmuaf.fit.api.agency.Agency" %>
<%@ page import="vn.edu.hcmuaf.fit.api.agency.AgencyDAO" %>
<%@ page import="vn.edu.hcmuaf.fit.api.users.User" %>
<%@ page import="vn.edu.hcmuaf.fit.api.users.UserDAO" %>
<%@ page import="vn.edu.hcmuaf.fit.until.TranportUntil" %>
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
<%
    List<Agency> reviews = AgencyDAO.getInstance().list("", Agency.class, null, null, null, null);

    List<User> users = UserDAO.getInstance().list(" and permission ='ADMIN'", User.class, null, null, null, null);

    String userId = (String) request.getAttribute("userId");
    String email = (String) request.getAttribute("email");
    String name = (String) request.getAttribute("name");
    String phone = (String) request.getAttribute("phone");
    String address = (String) request.getAttribute("address");
    String location_tinh = (String) request.getAttribute("location_tinh");
    String location_huyen = (String) request.getAttribute("location_huyen");
    String location_xa = (String) request.getAttribute("location_xa");

    List<String> errors = (List<String>) request.getAttribute("errors");

%>
<!--Double navigation-->
<div class="modal fade" id="modal_show" tabindex="-1" role="dialog" aria-labelledby="myModalLabel"
     aria-hidden="true">
    <div class="modal-dialog modal-notify modal-warning" role="document">
        <!--Content-->
        <div class="modal-content">
            <!--Header-->
            <div class="modal-header">
                <p class="heading lead text-uppercase">thêm </p>

                <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                    <span aria-hidden="true" class="white-text">&times;</span>
                </button>
            </div>

            <!--Body-->
            <div class="modal-body">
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
                <form id="form" action="${pageContext.request.contextPath}/admin/manage/agency" method="POST">
                    <table class="table table-hover border">
                        <thead>
                        </thead>
                        <tbody>
                        <tr>
                            <th>
                                người quản lý
                            </th>
                            <td><select name="userId" required data-value-type="number"
                                        searchable="Search and add here..." id="userId"
                                        class="mdb-select md-form m-0 ">

                                <%for (int j = 0; j < users.size(); j++) {%>

                                <option <%= userId != null ? Integer.parseInt(userId) == users.get(j).getId() ? "checked" : j == 0 ? "selected" : "" : ""%>
                                        value="<%=users.get(j).getId()%>"><%=users.get(j).getEmail()%>
                                </option>
                                <%}%>
                            </select></td>
                        </tr>
                        <tr>
                            <th><label data-error="error" data-success="right" for="input-char-counter4">Email</label>
                            </th>
                            <td>
                                <div class="md-form m-0"><input id="input-char-counter4" name="email" type="email"
                                                                required value="<%=email!=null?email:""%>"
                                                                class="form-control validate m-0">
                                </div>
                            </td>
                        </tr>
                        <tr>
                            <th><label data-error="error" data-success="right" for="input-char-counter5">Phone</label>
                            </th>
                            <td>
                                <div class="md-form m-0"><input id="input-char-counter5" name="phone" type="text"
                                                                required value="<%=phone!=null?phone:""%>"
                                                                pattern="^0\d{9}$"
                                                                title="số điện thoại phải bắt đầu là 0 và có 10 chữ số"
                                                                class="form-control validate m-0">
                                </div>
                            </td>
                        </tr>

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
                            <th><label data-error="error" data-success="right" for="input-char-counter2">Address</label>
                            </th>
                            <td>
                                <div class="md-form m-0">
                                    <input id="input-char-counter2" name="address" type="text"
                                           required value="<%=address!=null?address:""%>"
                                           class="form-control validate m-0">
                                </div>
                            </td>
                        </tr>

                        <tr>
                            <th>
                                enable
                            </th>
                            <td>
                                <div class="custom-control custom-switch">
                                    <input name="enable" type="checkbox" value="false"
                                           class="custom-control-input validate m-0" id="enable">
                                    <label data-error="error" data-success="right" class="custom-control-label"
                                           for="enable"></label>

                                </div>
                            </td>
                        </tr>
                        <tr>
                            <th>
                                Tỉnh
                            </th>
                            <td>
                                <div class="md-form  m-0">
                                    <select class="mdb-select m-0"
                                            id="tinh" data-value="number" name="location_tinh">
                                    </select>
                                </div>
                            </td>
                        </tr>
                        <tr>
                            <th>huyện</th>
                            <td>
                                <div class="md-form  m-0">
                                    <select class="mdb-select  "
                                            id="huyen" data-value="number" name="location_huyen">
                                    </select>

                                </div>
                            </td>
                        </tr>
                        <tr>
                            <th>
                                xã
                            </th>
                            <td>
                                <div class="md-form  m-0">
                                    <select class="mdb-select m-0 "
                                            id="xa" name="location_xa">
                                    </select>
                                </div>
                            </td>
                        </tr>
                        </tbody>
                    </table>
                    <div class="modal-footer justify-content-center">
                        <button type="submit" class="btn btn-warning text-uppercase  ">tạo</button>
                        <a type="button" class="btn btn-outline-warning waves-effect text-uppercase  "
                           data-dismiss="modal">Hủy</a>
                    </div>
                </form>
            </div>

            <!--Footer-->

        </div>
        <!--/.Content-->
    </div>
</div>
<!--Main Layout-->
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

                    <a href="" class="white-text mx-3 text-uppercase ">danh sách chi nhánh</a>

                    <div>
                        <button type="button" class="btn btn-outline-white btn-rounded btn-sm px-2">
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
                        <button id="btn_show" type="button"
                                class="btn btn-outline-white btn-rounded btn-sm px-2">
                            <i class="fa-solid fa-plus"></i>
                        </button>
                    </div>

                </div>
                <!--/Card image-->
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
                                        <th>address</th>
                                        <td class="font-weight-normal align-left-10 detail-address"></td>
                                    </tr>
                                    <tr>
                                        <th>updated_at</th>
                                        <td class="font-weight-normal align-left-10 detail-updated_at"></td>
                                    </tr>
                                    <tr>
                                        <th>phone</th>
                                        <td class="font-weight-normal align-left-10 detail-phone"></td>
                                    </tr>
                                    <tr>
                                        <th>enable</th>
                                        <td class="font-weight-normal align-left-10 detail-enable"></td>
                                    </tr>
                                    <tr>
                                        <th>name</th>
                                        <td class="font-weight-normal align-left-10 detail-name"></td>
                                    </tr>
                                    <tr>
                                        <th>created_at</th>
                                        <td class="font-weight-normal align-left-10 detail-created_at"></td>
                                    </tr>
                                    <tr>
                                        <th>id</th>
                                        <td class="font-weight-normal align-left-10 detail-id"></td>
                                    </tr>
                                    <tr>

                                        <th>email</th>
                                        <td class="font-weight-normal align-left-10 detail-email"></td>
                                    </tr>
                                    <tr>
                                        <th> email user</th>
                                        <td class="font-weight-normal align-left-10 detail-email2"></td>
                                    </tr>
                                    <tr>
                                        <th> huyen</th>
                                        <td class="font-weight-normal align-left-10 detail-huyen"></td>
                                    </tr>
                                    <tr>
                                        <th>tinh</th>
                                        <td class="font-weight-normal align-left-10 detail-tinh"></td>
                                    </tr>
                                    <tr>
                                        <th> xa</th>
                                        <td class="font-weight-normal align-left-10 detail-xa"></td>
                                    </tr>
                                    <tr>
                                    </tbody>
                                </table>

                            </div>
                            <!--Footer-->
                            <div class="modal-footer">
                                <button type="button" class="btn btn-outline-default text-uppercase">
                                    close
                                </button>
                            </div>
                        </div>

                    </div>
                </div>
                <!--Modal: modalConfirmDelete-->
                <!--Modal: modalConfirmDelete-->
                <div class="px-4">

                    <div class="table-wrapper">
                        <!--Table-->
                        <table id="detail" class="table border table-hover mb-0">

                            <!--Table head-->
                            <thead>
                            <tr>
                                <th class="th-sm">
                                    #
                                </th>
                                <th class="th-lg">
                                    name
                                </th>
                                <th class="th-lg">
                                    address
                                </th>
                                <th class="th-lg">
                                    phone
                                </th>
                                <th class="th-lg">
                                    email
                                </th>
                                <th class="th-lg">

                                    date
                                </th>
                                <th class="th-lg">

                                    action
                                </th>
                            </tr>
                            </thead>
                            <!--Table head-->

                            <!--Table body-->
                            <tbody>
                            <tr>
                                <%
                                    for (int i = 0; i < reviews.size(); i++) {

                                %>
                                <td><%=i%>
                                </td>
                                <td><%=reviews.get(i)._users().getName()%>
                                </td>
                                <td><%=reviews.get(i).getAddress()%>
                                </td>
                                <td><%=reviews.get(i).getPhone()%>
                                </td>
                                <td><%=reviews.get(i).getEmail()%>
                                </td>
                                <td>
                                    <%=reviews.get(i).getCreated_at()%>
                                    </br>
                                    <%=reviews.get(i).getUpdated_at()%>
                                </td>
                                <td>
                                    <a><i val="<%=reviews.get(i).getId()%>"
                                          class="fa-regular fa-eye"></i></a>
                                    <a href="/admin/manage/agency/edit?id=<%=reviews.get(i).getId()%>"><i
                                            class="far fa-edit"></i></a>
                                    <a><i val="<%=reviews.get(i).getId()%>"
                                          class="far fa-trash-alt"></i></a>
                                    <a href="/admin/manage/agency?id=<%=reviews.get(i).getId()%>">
                                        <i class="fa-solid fa-up-right-from-square mr-1">
                                        </i>
                                    </a>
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
    <script src="/js/admin/form.js"></script>

    <script>
        var table;
        $(document).ready(function () {

            <%  String token = TranportUntil.getAccessToken();%>
            getTinh();

            const tinh = <%=location_tinh%>;
            const huyen =<%=location_huyen%>;
            const xa = <%=location_xa%>;


            function getTinh() {
                $.ajax({
                    url: "http://140.238.54.136/api/province",
                    headers: {
                        "Authorization": "<%=token%>"
                    },
                    type: "GET",
                    dataType: "json",
                    contentType: 'application/json'
                }).done(function (responseText) {
                    if (responseText.original.status === 200) {
                        let data = responseText.original.data;
                        let html = '';
                        for (let i = 0; i < data.length; i++) {
                            html += '<option value="' + data[i].ProvinceID + '" ' + (tinh !== null ? tinh === data[i].ProvinceID ? "checked" : i === 0 ? "selected" : "" : "") + ' >' + data[i].ProvinceName + '</option>';
                        }
                        $('#tinh').html("");
                        $('#tinh').html(html);
                        getHuyen($('#tinh option:selected').val());
                        $('#tinh').materialSelect();
                        // $('.mdb-select').materialSelect();
                    }
                }).fail(function (jqXHR, status, error) {
                    alert('that bai', 'warning')
                    if (jqXHR.status !== 500) {
                        warningAlert('Lỗi liệu lỗi');
                    } else warningAlert("Xảy ra lỗi. <br/>Vui lòng liên hệ Admin.");
                });
            }


            function getHuyen(huyen) {
                $.ajax({
                    url: "http://140.238.54.136/api/district",
                    headers: {
                        "Authorization": "<%=token%>"
                    },
                    data: {
                        provinceID: huyen
                    },
                    type: "GET",
                    dataType: "json",
                    contentType: 'application/json'
                }).done(function (responseText) {
                    if (responseText.original.status === 200) {
                        let data = responseText.original.data;
                        let html = '';
                        for (let i = 0; i < data.length; i++) {
                            html += '<option value="' + data[i].DistrictID + '" ' + (huyen !== null ? huyen === data[i].DistrictID ? "checked" : i === 0 ? "selected" : "" : "") + '>' + data[i].DistrictName + '</option>';
                        }
                        $('#huyen').html("");
                        $('#huyen').html(html);
                        getXa($('#huyen option:selected').val());
                        // $('.mdb-select').materialSelect();
                        $('#huyen').materialSelect();
                    }

                }).fail(function (jqXHR, status, error) {
                    alert('that bai', 'warning')
                    if (jqXHR.status !== 500) {
                        warningAlert('Lỗi liệu lỗi');
                    } else warningAlert("Xảy ra lỗi. <br/>Vui lòng liên hệ Admin.");
                });
            }

            $('#tinh').on('change', function (e) {
                let id = $(this).val();
                getHuyen(id);

            })
            $('#userId').materialSelect();

            function getXa(xa) {
                $.ajax({
                    url: "http://140.238.54.136/api/ward",
                    headers: {
                        "Authorization": "<%=token%>"
                    },
                    data: {
                        districtID: xa
                    },
                    type: "GET",
                    dataType: "json",
                    contentType: 'application/json'
                }).done(function (responseText) {
                    if (responseText.original.status === 200) {
                        let data = responseText.original.data;
                        let html = '';
                        for (let i = 0; i < data.length; i++) {
                            html += '<option value="' + data[i].WardCode + '" ' + (xa !== null ? xa === data[i].WardCode ? "checked" : i === 0 ? "selected" : "" : ""
                                )
                                + ' >' + data[i].WardName + '</option>';
                        }
                        $('#xa').html("");
                        $('#xa').html(html);
                        $('#xa').materialSelect();

                    }
                }).fail(function (jqXHR, status, error) {
                    alert('that bai', 'warning')
                    if (jqXHR.status !== 500) {
                        warningAlert('Lỗi liệu lỗi');
                    } else warningAlert("Xảy ra lỗi. <br/>Vui lòng liên hệ Admin.");
                });
            }


            $('#huyen').on('change', function (e) {
                let id = $(this).val();
                getXa(id);

            })

            $(' tbody').on('click', 'i.fa-eye', function () {
                view($(this).attr('val'));
            });


            function view(id) {
                $.ajax({
                    type: 'GET', url: "/api/agency" + "?id=" + id

                }).done(function (responseText) {
                    $('#viewDetail').modal();
                    $('#viewDetail .detail-address').text(responseText.agency.address);
                    $('#viewDetail .detail-updated_at').text(responseText.agency.updated_at);
                    $('#viewDetail .detail-phone').text(responseText.agency.phone);
                    $('#viewDetail .detail-enable').text(responseText.agency.enable);
                    $('#viewDetail .detail-name').text(responseText.agency.name);
                    $('#viewDetail .detail-created_at').text(responseText.agency.created_at);
                    $('#viewDetail .detail-email').text(responseText.agency.email);
                    $('#viewDetail .detail-email2').text(responseText.email);
                    $('#viewDetail .detail-xa').text(responseText.xa);
                    $('#viewDetail .detail-tinh').text(responseText.tinh);
                    $('#viewDetail .detail-huyen').text(responseText.huyen);
                }).fail(function (jqXHR, status, error) {
                    if (jqXHR.status !== 500) {
                        warningAlert('Lỗi liệu lỗi');
                    } else warningAlert("Xảy ra lỗi. <br/>Vui lòng liên hệ Admin.");
                })
            }

            table = $('table#detail').DataTable({
                "scrollY": "100vh",
                "scrollCollapse": true,
                "paging": true,
                "pagingType": "full_numbers"
            });
            $('.dataTables_length').addClass('bs-select');
            // SideNav Initialization


        })
    </script>
</content>
</body>

</html>

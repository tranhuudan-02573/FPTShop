<%@ page import="vn.edu.hcmuaf.fit.api.brands.Brand" %>
<%@ page import="java.util.List" %>
<%@ page import="vn.edu.hcmuaf.fit.api.promots.Promot" %>
<%@ page import="vn.edu.hcmuaf.fit.api.reviews.Review" %>
<%@ page import="vn.edu.hcmuaf.fit.api.agency.Agency" %>
<%@ page import="vn.edu.hcmuaf.fit.api.vendor.Vendor" %>
<%@ page import="vn.edu.hcmuaf.fit.api.vendor.VendorDAO" %>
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
    List<Vendor> reviews =   VendorDAO.getInstance().list("", Vendor.class, null, null, null, null);
    List<String> errors = (List<String>) request.getAttribute("errors");
    String address = (String) request.getAttribute("address");
    String email = (String) request.getAttribute("email");
    String phone = (String) request.getAttribute("phone");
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
                <form id="form" action="/admin/manage/vendor" method="post">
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
                                           required value="<%=address!=null?address:""%>"
                                           class="form-control validate m-0">
                                </div>
                            </td>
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
                                        <th>id</th>
                                        <td class="font-weight-normal align-left-10 detail-id"></td>
                                    </tr>
                                    <tr>
                                        <th>userId</th>
                                        <td class="font-weight-normal align-left-10 detail-userId"></td>
                                    </tr>
                                    <tr>
                                        <th>phoneId</th>
                                        <td class="font-weight-normal align-left-10 detail-phoneId"></td>
                                    </tr>
                                    <tr>
                                        <th>content</th>
                                        <td class="font-weight-normal align-left-10 detail-content"></td>
                                    </tr>
                                    <tr>
                                        <th>star</th>
                                        <td class="font-weight-normal align-left-10 detail-star"></td>
                                    </tr>
                                    <tr>
                                        <th>status</th>
                                        <td class="font-weight-normal align-left-10 detail-status"></td>
                                    </tr>
                                    <tr>
                                        <th>customerid</th>
                                        <td class="font-weight-normal align-left-10 detail-customerId"></td>
                                    </tr>
                                    <tr>

                                        <th>created_at</th>
                                        <td class="font-weight-normal align-left-10 detail-created"></td>
                                    </tr>
                                    <tr>
                                        <th> updated_at</th>
                                        <td class="font-weight-normal align-left-10 detail-updated"></td>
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
                                <td><%=reviews.get(i).getName()%>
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
                                    <a href="/admin/manage/vendor/edit?id=<%=reviews.get(i).getId()%>"><i
                                            class="far fa-edit"></i></a>
                                    <a><i val="<%=reviews.get(i).getId()%>"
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
    <script src="/js/admin/form.js"></script>

    <script>
        $(document).ready(function () {


            $(' tbody').on('click', 'i.fa-eye', function () {
                view($(this).attr('val'));
            });


            function view(id) {
                $.ajax({
                    type: 'GET', url: "/api/review" + "?id=" + id


                }).done(function (responseText) {
                    $('#viewDetail').modal();
                    $('#viewDetail .detail-id').text(responseText.id);
                    $('#viewDetail .detail-userId').text(responseText.userId);
                    $('#viewDetail .detail-phoneId').text(responseText.phoneId);
                    $('#viewDetail .detail-content').text(responseText.content);
                    $('#viewDetail .detail-star').text(responseText.star);
                    $('#viewDetail .detail-status').text(responseText.status);
                    $('#viewDetail .detail-created').text(responseText.created_at);
                    $('#viewDetail .detail-updated').text(responseText.updated_at);
                }).fail(function (jqXHR, status, error) {
                    if (jqXHR.status !== 500) {
                        warningAlert('Lỗi liệu lỗi');
                    } else warningAlert("Xảy ra lỗi. <br/>Vui lòng liên hệ Admin.");
                })
            }

            $('table#detail').DataTable({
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

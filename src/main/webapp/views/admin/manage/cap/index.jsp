<%@ page import="java.util.List" %>
<%@ page import="vn.edu.hcmuaf.fit.api.caps.Cap" %>
<%@ page import="vn.edu.hcmuaf.fit.api.caps.CapDAO" %>
<%@ page import="vn.edu.hcmuaf.fit.api.brands.Brand" %>
<%@ page import="vn.edu.hcmuaf.fit.api.brands.BrandDAO" %>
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
    List<Cap> listCap = CapDAO.getInstance().
            list
                    (
                            ""
                            ,
                            Cap
                                    .
                                    class
                            ,
                            null
                            ,
                            null
                            ,
                            null
                            ,
                            null
                    );
    List
            <
                    String
                    >
            errors
            =
            (
                    List
                            <
                                    String
                                    >
                    )
                    request
                            .
                            getAttribute
                                    (
                                            "errors"
                                    );
%>
<!--Double navigation-->


<!-- Central Modal Medium Success -->
<div class="modal fade" id="modal_show" tabindex="-1" role="dialog" aria-labelledby="myModalLabel"
     aria-hidden="true">
    <div class="modal-dialog modal-notify modal-warning" role="document">
        <!--Content-->
        <div class="modal-content">
            <!--Header-->
            <div class="modal-header">
                <p class="heading lead text-uppercase">thêm bộ nhớ</p>

                <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                    <span aria-hidden="true" class="white-text">&times;</span>
                </button>
            </div>
            <!--Body-->
            <div class="modal-body">
                <%

                    if
                    (
                            errors
                                    !=
                                    null
                                    &&
                                    !
                                            errors
                                                    .
                                                    isEmpty
                                                            (
                                                            )
                    ) { %>
                <div class="alert alert-warning alert-dismissible fade show" role="alert">
                    <% for
                    (
                            String
                                    error
                            :
                            errors
                    ) { %> <strong><%= error %>
                </strong> <br> <% } %>
                    <button type="button" class="close" data-dismiss="alert" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                </div>
                <%
                    }
                %>
                <form id="form" action="/admin/manage/phone/cap" method="post">
                    <table class="table table-hover border">
                        <thead>

                        </thead>
                        <tbody>


                        <tr>
                            <th>
                                <label data-error="error" data-success="right" for="input-char-counter1"> cap</label>
                            </th>
                            <td>
                                <div class="md-form m-0">
                                    <input id="input-char-counter1" type="number" name="cap"
                                           required
                                           class="form-control validate m-0 ">
                                </div>
                            </td>
                        </tr>
                        <tr>
                            <th>unit</th>
                            <td>
                                <select class="mdb-select md-form" required name="unit">
                                    <option selected
                                            value="GB">GB
                                    </option>
                                    <option
                                            value="TB">TB
                                    </option>
                                </select>
                            </td>
                        </tr>
                        </tbody>
                    </table>
                    <div class="modal-footer justify-content-center">
                        <button type="submit"
                                class="btn btn-warning text-uppercase  ">tạo
                        </button>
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
<!-- Central Modal Medium Success -->
<!-- Central Modal Medium Success-->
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

                    <a href="" class="white-text mx-3 text-uppercase ">danh sách bộ nhớ</a>

                    <div>
                        <button type="button" class="btn btn-outline-white btn-rounded btn-sm px-2">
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
                                        <th>cap</th>
                                        <td class="font-weight-normal align-left-10 detail-cap"></td>
                                    </tr>
                                    <tr>
                                        <th>unit</th>
                                        <td class="font-weight-normal align-left-10 detail-unit"></td>
                                    </tr>
                                    <tr>
                                        <th>Created_at</th>
                                        <td class="font-weight-normal align-left-10 detail-created"></td>
                                    </tr>
                                    <tr>
                                        <th>Updated_at</th>
                                        <td class="font-weight-normal align-left-10 detail-updated"></td>
                                    </tr>

                                    </tbody>
                                </table>

                            </div>
                            <!--Footer-->
                            <div class="modal-footer">
                                <button type="button" id="delete" val="" class="btn btn-outline-default text-uppercase"
                                >xóa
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
                                    cap
                                </th>
                                <th class="th-lg">
                                    date
                                </th>
                                <th class="th-lg">

                                    action
                                </th>
                            </tr>
                            </thead>
                            <tbody>
                            <%
                                for
                                (
                                        int
                                        i
                                        =
                                        0
                                        ;
                                        i
                                                <
                                                listCap
                                                        .
                                                        size
                                                                (
                                                                )
                                        ;
                                        i
                                                ++
                                ) {


                            %>
                            <tr>
                                <th scope="row">
                                    <input class="form-check-input" type="checkbox" id="checkbox1">
                                    <label class="form-check-label" for="checkbox1" class="label-table"></label>
                                </th>
                                <td><%= i%>
                                </td>
                                <td><%= listCap
                                        .
                                        get
                                                (
                                                        i
                                                )
                                                .
                                        getCap
                                                (
                                                )
                                        +
                                        " "
                                        +
                                        listCap
                                                .
                                                get
                                                        (
                                                                i
                                                        )
                                                        .
                                                getUnit
                                                        (
                                                        )%>
                                </td>
                                <td><%= listCap
                                        .
                                        get
                                                (
                                                        i
                                                )
                                                .
                                        getCreated_at
                                                (
                                                )%>
                                    </br>
                                    <%= listCap
                                            .
                                            get
                                                    (
                                                            i
                                                    )
                                                    .
                                            getUpdated_at
                                                    (
                                                    )%>
                                </td>
                                <td>
                                    <a href="/admin/manage/phone/cap/edit?id=<%=listCap.get(i).getId()%>"><i
                                            class="far fa-edit"></i></a>

                                    <a><i val="<%=listCap.get(i).getId()%>" class="far fa-trash-alt"></i></a>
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

            $(' tbody').on('click', 'i.fa-trash-alt', function () {
                data = {

                    id: $(this).attr('val')
                }
                dele(data, "/api/cap");
            });
            $('#delete').on('click', function () {
                data = {

                    id: $(this).attr('val')
                }
                dele(data, "/api/cap");
            })


            $(' tbody').on('click', 'i.fa-eye', function () {
                view($(this).attr('val'));
            });


            function view(id) {
                $.ajax({
                    type: 'GET', url: "/api/cap" + "?id=" + id


                }).done(function (responseText) {
                    $('#viewDetail').modal();
                    $('#viewDetail .detail-id').text(responseText.id);
                    $('#viewDetail .detail-cap').text(responseText.cap);
                    $('#viewDetail .detail-unit').text(responseText.unit);
                    $('#viewDetail .detail-created').text(responseText.created_at);
                    $('#viewDetail .detail-updated').text(responseText.updated_at);
                    $('#viewDetail #edit').attr('href', '/admin/manage/phone/cap/edit?id=' + responseText.id);
                    $('#viewDetail #delete').attr('val', responseText.id);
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

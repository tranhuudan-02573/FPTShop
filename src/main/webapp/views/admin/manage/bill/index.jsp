<%@ page import="java.util.List" %>
<%@ page import="vn.edu.hcmuaf.fit.api.caps.Cap" %>
<%@ page import="vn.edu.hcmuaf.fit.api.caps.CapDAO" %>
<%@ page import="vn.edu.hcmuaf.fit.api.brands.Brand" %>
<%@ page import="vn.edu.hcmuaf.fit.api.brands.BrandDAO" %>
<%@ page import="vn.edu.hcmuaf.fit.api.bills.Bill" %>
<%@ page import="vn.edu.hcmuaf.fit.api.bills.BillDAO" %>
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
    List<Bill> bills = BillDAO.getInstance().listBill("");

%>
<!--Double navigation-->


<!-- Central Modal Medium Success -->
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

                    <a href="" class="white-text mx-3 text-uppercase ">danh sách Bill</a>

                    <div>
                        <button type="button" class="btn btn-outline-white btn-rounded btn-sm px-2">
                            <i class="fa-solid fa-check-to-slot"></i>
                        </button>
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
                                        <th>C</th>
                                        <td class="font-weight-normal align-left-10 detail-c"></td>
                                    </tr>
                                    <tr>
                                        <th>Before</th>
                                        <td class="font-weight-normal align-left-10 detail-before"></td>
                                    </tr>
                                    <tr>
                                        <th>OU</th>
                                        <td class="font-weight-normal align-left-10 detail-ou"></td>
                                    </tr>
                                    <tr>
                                        <th>Issuer DN</th>
                                        <td class="font-weight-normal align-left-10 detail-issuerDN"></td>
                                    </tr>
                                    <tr>
                                        <th>Name</th>
                                        <td class="font-weight-normal align-left-10 detail-name"></td>
                                    </tr>
                                    <tr>
                                        <th>Revision</th>
                                        <td class="font-weight-normal align-left-10 detail-revision"></td>
                                    </tr>
                                    <tr>
                                        <th>Seri</th>
                                        <td class="font-weight-normal align-left-10 detail-seri"></td>
                                    </tr>
                                    <tr>
                                        <th>Signature Covers Whole Document</th>
                                        <td class="font-weight-normal align-left-10 detail-signatureCoversWholeDocument"></td>
                                    </tr>
                                    <tr>
                                        <th>Signature Integrity And Authenticity</th>
                                        <td class="font-weight-normal align-left-10 detail-signatureIntegrityAndAuthenticity"></td>
                                    </tr>
                                    <tr>
                                        <th>Subject Alternative Names</th>
                                        <td class="font-weight-normal align-left-10 detail-subjectAlternativeNames"></td>
                                    </tr>
                                    <tr>
                                        <th>Subject DN</th>
                                        <td class="font-weight-normal align-left-10 detail-subjectDN"></td>
                                    </tr>
                                    <tr>
                                        <th>Version</th>
                                        <td class="font-weight-normal align-left-10 detail-version"></td>
                                    </tr>
                                    <!-- Add more rows for other fields -->


                                    </tbody>
                                </table>

                            </div>
                            <!--Footer-->
                            <div class="modal-footer">
                                <button type="button" class="btn btn-outline-default text-uppercase" id="delete" val="">
                                    close
                                </button>
                                <a href="" id="edit" class="btn btn-default text-uppercase edit">chỉnh sửa</a>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Modal: modalCart -->
                <!-- Modal: modalCart -->
                <!--Modal: modalConfirmDelete-->
                <!--Modal: modalConfirmDelete-->
                <div class="px-4">

                    <div class="table-wrapper">
                        <!--Table-->
                        <table id="detail5" class="table border table-hover mb-0">

                            <!--Table head-->
                            <thead>
                            <tr>
                                <th>
                                    <input class="form-check-input" type="checkbox" id="checkbox">
                                    <label class="form-check-label" for="checkbox" class="mr-2 label-table"></label>
                                </th>
                                <th>id</th>
                                <th>create</th>
                                <th>updated_at</th>
                                <th>status</th>
                                <th>operations</th>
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
                                                bills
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
                                <td><%= bills.get(i).getCreated_at()%>
                                </td>
                                <td><%= bills.get(i).getUpdated_at()%>
                                </td>
                                <td><%= bills.get(i).getStatus()%>
                                </td>

                                <td>
                                    <a class="sign_document"><i
                                            val="<%=bills.get(i).getId()%>" class="fa-solid fa-signature"></i></a>
                                    <%if (bills.get(i).getStatus().equals("đã ký")) {%>
                                    <a><i val="<%=bills.get(i).getId()%>"
                                          class="fa-solid fa-arrows-to-eye"></i></a>

                                    <%}%>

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

            $(".fa-arrows-to-eye").click(function () {
                let id_o = $(this).attr('val')
                $.ajax({
                    url: "/api/view-bill?id=" + id_o,
                }).done(function (responseText) {
                    if (responseText == null) {
                        alert('sai mật khẩu', 'error')
                    } else {
                        $('#viewDetail').modal();
                        $('#viewDetail .detail-st').text(responseText.ST);
                        $('#viewDetail .detail-c').text(responseText.C);
                        $('#viewDetail .detail-before').text(responseText.before);
                        $('#viewDetail .detail-ou').text(responseText.OU);
                        $('#viewDetail .detail-issuerDN').text(responseText.issuerDN);
                        $('#viewDetail .detail-name').text(responseText.name);
                        $('#viewDetail .detail-revision').text(responseText.revision);
                        $('#viewDetail .detail-seri').text(responseText.seri);
                        $('#viewDetail .detail-signatureCoversWholeDocument').text(responseText.signatureCoversWholeDocument);
                        $('#viewDetail .detail-signatureIntegrityAndAuthenticity').text(responseText.signatureIntegrityAndAuthenticity);
                        $('#viewDetail .detail-subjectAlternativeNames').text(responseText.subjectAlternativeNames);
                        $('#viewDetail .detail-subjectDN').text(responseText.subjectDN);
                        $('#viewDetail .detail-version').text(responseText.version);
                    }


                }).fail(function () {
                    if (jqXHR.status !== 500) {
                        warningAlert('Lỗi liệu lỗi');
                    } else warningAlert("Xảy ra lỗi. <br/>Vui lòng liên hệ Admin.");
                });
            });


            function check() {
                $.ajax({
                    url: "/api/verify-bill"
                }).done(function (responseText) {
                    if (responseText) {
                        alert('tất cả đều ổn', 'success')
                    } else {
                        alert('bị lỗi chũ ký', 'error')
                    }
                }).fail(function () {
                    let jqXHR = $.ajax();
                    if (jqXHR.status !== 500) {
                        warningAlert('Lỗi liệu lỗi');
                    } else warningAlert("Xảy ra lỗi. <br/>Vui lòng liên hệ Admin.");
                });
            }

            check();
            $(".fa-check-to-slot").click(function () {
                check();
            });
            // $('table#detail').DataTable({
            //     "scrollY": "100vh",
            //     "scrollCollapse": true,
            //     "paging": true,
            //     "pagingType": "full_numbers"
            // });
            // $('.dataTables_length').addClass('bs-select');
            // // SideNav Initialization
            $("i.fa-signature").click(function () {
                let id_o = $(this).attr('val')
                console.log(id_o)
                $.ajax({
                    url: "/api/verify-bill?id=" + id_o,
                }).done(function (responseText) {
                    console.log(responseText)
                    if (responseText === "success") {
                        alert(' đã ký và thành công', 'success')
                    }
                    if (responseText === "warning") {
                        alert('chưa ký  ', 'warning')
                    }
                    if (responseText === "error") {
                        alert('ký thất bại', 'error')
                    }
                }).fail(function () {
                    let jqXHR = $.ajax();
                    if (jqXHR.status !== 500) {
                        warningAlert('Lỗi liệu lỗi');
                    } else warningAlert("Xảy ra lỗi. <br/>Vui lòng liên hệ Admin.");
                });
            });
            $('table#detail5').DataTable({
                dom: 'Bfrtip',
                buttons: [
                    'copy', 'csv', 'excel', 'pdf', 'print', {
                        text: 'JSON',
                        action: function (e, dt, button, config) {
                            var data = dt.buttons.exportData();

                            $.fn.dataTable.fileSave(
                                new Blob([JSON.stringify(data)]),
                                'Export.json'
                            );
                        }
                    }, {
                        extend: 'colvis',
                        collectionLayout: 'fixed columns',
                        collectionTitle: 'Column visibility control'
                    }
                ],
                "scrollY": "100vh",
                "scrollCollapse": true,
                "paging": true,
                "pagingType": "full_numbers",

            });

        })
    </script>
</content>
</body>

</html>

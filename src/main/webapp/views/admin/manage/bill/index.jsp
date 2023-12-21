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

                                    <a><i val="<%=bills.get(i).getId()%>" class="far fa-trash-alt"></i></a>

                                    <%
                                        if (bills.get(i).getStatus().equals("đã ký")) {
                                    %>
                                    <a val="<%=bills.get(i).getId()%>" class="sign_document"><i
                                            class="fa-solid fa-signature"></i></a>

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
            $(".sign_document").click(function () {
                let id_o = $(this).attr('val')
                $.ajax({
                    url: "/api/verify-bill?id=" + id_o,
                }).done(function (responseText) {
                    console.log(responseText)
                    if (responseText === "true") {
                        alert('thành công', 'success')
                    } else {
                        alert('thất bại', 'warning')
                    }
                }).fail(function () {
                    alert('that bai', 'warning')
                    if (jqXHR.status !== 500) {
                        warningAlert('Lỗi liệu lỗi');
                    } else warningAlert("Xảy ra lỗi. <br/>Vui lòng liên hệ Admin.");
                });
            });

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

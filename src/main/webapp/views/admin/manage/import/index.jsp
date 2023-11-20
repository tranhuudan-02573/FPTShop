<%@ page import="vn.edu.hcmuaf.fit.api.colors.Color" %>
<%@ page import="java.util.List" %>
<%@ page import="vn.edu.hcmuaf.fit.api.endows.Endow" %>
<%@ page import="vn.edu.hcmuaf.fit.api.nhapxuat.ImportInvoice" %>
<%@ page import="vn.edu.hcmuaf.fit.helper.format.FormatMoney" %>
<%@ page import="vn.edu.hcmuaf.fit.api.nhapxuat.ImportInvoiceDAO" %>
<%@ page import="vn.edu.hcmuaf.fit.api.agency.Agency" %>
<%@ page import="vn.edu.hcmuaf.fit.api.agency.AgencyDAO" %>
<%@ page import="vn.edu.hcmuaf.fit.api.vendor.Vendor" %>
<%@ page import="vn.edu.hcmuaf.fit.api.vendor.VendorDAO" %>
<%@ page import="vn.edu.hcmuaf.fit.until.SessionUntil" %>
<%@ page import="vn.edu.hcmuaf.fit.api.users.User" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@include file="/common/taglib.jsp" %>
<c:url var="APIurl" value="/api/color"/>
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
    List<Agency> agencies = AgencyDAO.getInstance().list("", Agency.class, null, null, null, null);
    List<Vendor> vendors = VendorDAO.getInstance().list("", Vendor.class, null, null, null, null);
    User u = (User) SessionUntil.get(request, "ADMIN");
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
                <form id="form">
                    <table class="table table-hover border">
                        <thead>

                        </thead>
                        <tbody>


                        <tr>
                            <select name="agencyId" required data-value-type="number"
                                    searchable="Search and add here..."
                                    class="mdb-select md-form">

                                <%for (Agency a : agencies) {%>

                                <option value="<%=a.getId()%>"><%=a.getAddress()%>
                                </option>
                                <%}%>
                            </select>
                        </tr>
                        <tr>
                            <select name="vendorId" required data-value-type="number"
                                    searchable="Search and add here..."
                                    class="mdb-select md-form">

                                <%for (Vendor v : vendors) {%>

                                <option value="<%=v.getId()%>"><%=v.getAddress()%>
                                </option>
                                <%}%>
                            </select>
                        </tr>
                        <th>start</th>
                        <td><input
                                id="end"
                                type="datetime-local"
                                name="started_at"
                        /></td>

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

                    <a href="" class="white-text mx-3 text-uppercase ">danh sách nhập</a>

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
                                        <th>Tên người nhập</th>
                                        <td class="font-weight-normal align-left-10 detail-name"></td>
                                    </tr>
                                    <tr>
                                        <th>Tên chi nhánh</th>
                                        <td class="font-weight-normal align-left-10 detail-agency-name"></td>
                                    </tr>
                                    <tr>
                                        <th>Địa chỉ chi nhánh</th>
                                        <td class="font-weight-normal align-left-10 detail-agency-address"></td>
                                    </tr>
                                    <tr>
                                        <th>Tên nhà cung cấp</th>
                                        <td class="font-weight-normal align-left-10 detail-vendor-name"></td>
                                    </tr>
                                    <tr>
                                        <th>Tổng số lượng</th>
                                        <td class="font-weight-normal align-left-10 detail-total"></td>
                                    </tr>
                                    <tr>
                                        <th>Tổng số tiền</th>
                                        <td class="font-weight-normal align-left-10 detail-price"></td>
                                    </tr>
                                    <tr>

                                        <th>created_at</th>
                                        <td class="font-weight-normal align-left-10 detail-created"></td>
                                    </tr>
                                    <tr>
                                        <th> updated_at</th>
                                        <td class="font-weight-normal align-left-10 detail-updated"></td>
                                    </tr>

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
                                    agency
                                </th>
                                <th class="th-lg">
                                    user
                                </th>
                                <th class="th-lg">
                                    vendor
                                </th>
                                <th class="th-lg">
                                    price
                                </th>
                                <th class="th-lg">
                                    total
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
                            <%

                                String id = request.getParameter("id");
                                String sql = "";
                                if (id != null) {
                                    sql = " and agencyId = " + id;
                                }
                                List<ImportInvoice> colors =   ImportInvoiceDAO.getInstance().list(sql, ImportInvoice.class, null, null, null, null);


                                for (int i = 0; i < colors.size(); i++) {
                            %>
                            <tr>
                                <th scope="row">
                                    <input class="form-check-input" type="checkbox"
                                           id="checkbox-<%=colors.get(i).getId()%>">
                                    <label class="form-check-label" for="checkbox-<%=colors.get(i).getId()%>"
                                           class="label-table"></label>
                                </th>
                                <td><%=i%>
                                </td>
                                <td><%=colors.get(i)._agency().getName()%>
                                </td>
                                <td><%=colors.get(i)._user().getName()%>
                                </td>
                                <td><%=colors.get(i)._vendor().getName()%>
                                </td>
                                <td><%=FormatMoney.format(colors.get(i).getPrice())%>
                                </td>
                                <td><%=colors.get(i).getTotal()%>
                                </td>
                                <td><%=colors.get(i).getCreated_at()%>
                                    </br>
                                    <%=colors.get(i).getUpdated_at()%>
                                </td>

                                <td>
                                    <a><i val="<%=colors.get(i).getId()%>"
                                          class="fa-regular fa-eye"></i></a>
                                    <a href="/admin/manage/agency/import/edit?id=<%=colors.get(i).getId()%>"><i
                                            class="far fa-edit"></i></a>

                                    <a><i val="<%=colors.get(i).getId()%>" class="far fa-trash-alt"></i></a>
                                    <a href="/admin/manage/agency/import?id=<%=colors.get(i).getId()%>">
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
        $(document).ready(function () {
            $('.mdb-select').materialSelect({});
            $('form#form').submit(function (event) {
                event.preventDefault();
                var form = $(this);
                var j = {};
                j = form.serializeJSON();
                j['userId'] =<%=u.getId()%>;
                add(j, "/api/import-invoice");
            });

            $(' tbody').on('click', 'i.fa-trash-alt', function () {
                data = {

                    id: $(this).attr('val')
                }
                dele(data, "/api/color");
            });
            $('#delete').on('click', function () {
                data = {

                    id: $(this).attr('val')
                }
                dele(data, "/api/color");
            })


            $(' tbody').on('click', 'i.fa-eye', function () {
                view($(this).attr('val'));
            });


            function view(id) {
                $.ajax({
                    type: 'GET', url: "/api/import-invoice" + "?id=" + id


                }).done(function (responseText) {
                    $('#viewDetail').modal();
                    $('#viewDetail .detail-id').text(responseText.importInvoice.id);
                    $('#viewDetail .detail-name').text(responseText.user.name);
                    $('#viewDetail .detail-agency-name').text(responseText.agency.name);
                    $('#viewDetail .detail-agency-address').text(responseText.agency.address);
                    $('#viewDetail .detail-vendor-name').text(responseText.vendor.name);
                    $('#viewDetail .detail-total').text(responseText.importInvoice.total);
                    $('#viewDetail .detail-price').text(responseText.importInvoice.price);
                    $('#viewDetail .detail-created').text(responseText.importInvoice.created_at);
                    $('#viewDetail .detail-updated').text(responseText.importInvoice.updated_at);
                    $('#viewDetail #edit').attr('href', '/admin/manage/agency/import/edit?id=' + responseText.id);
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

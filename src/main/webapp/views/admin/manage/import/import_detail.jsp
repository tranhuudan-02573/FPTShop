<%@ page import="vn.edu.hcmuaf.fit.api.brands.Brand" %>
<%@ page import="java.util.List" %>
<%@ page import="vn.edu.hcmuaf.fit.api.promots.Promot" %>
<%@ page import="vn.edu.hcmuaf.fit.api.reviews.Review" %>
<%@ page import="vn.edu.hcmuaf.fit.api.orders.Order" %>
<%@ page import="vn.edu.hcmuaf.fit.api.orderDetail.OrderDetail" %>
<%@ page import="vn.edu.hcmuaf.fit.api.orderDetail.OrderDetailDAO" %>
<%@ page import="vn.edu.hcmuaf.fit.api.nhapxuat.ImportInvoice" %>
<%@ page import="vn.edu.hcmuaf.fit.api.nhapxuat.ImportInvoiceDAO" %>
<%@ page import="vn.edu.hcmuaf.fit.api.nhapxuat.chitietnhap.ImportInvoiceDetail" %>
<%@ page import="vn.edu.hcmuaf.fit.api.nhapxuat.chitietnhap.ImportInvoiceDetailDAO" %>
<%@ page import="vn.edu.hcmuaf.fit.api.phones.PhoneDAO" %>
<%@ page import="vn.edu.hcmuaf.fit.api.phones.Phone" %>
<%@ page import="vn.edu.hcmuaf.fit.until.CookieUntil" %>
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

<body>
<%
    List<Phone> phones = PhoneDAO.getInstance().list("", Phone.class, null, null, null, null);

%>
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
                            <th>
                                phoneId
                            </th>
                            <td><select name="phoneId" id="phone" required data-value-type="number"
                                        searchable="Search and add here..."
                                        class="mdb-select md-form m-0">

                                <%for (Phone p : phones) {%>

                                <option value="<%=p.getId()%>"><%=p.getName()%>
                                </option>
                                <%}%>

                            </select></td>
                        </tr>
                        <tr>
                            <th>
                                capId
                            </th>
                            <td>
                                <select id="cap" name="capId" required data-value-type="number"
                                        searchable="Search and add here..."
                                        class="mdb-select md-form m-0">

                                </select>
                            </td>
                        </tr>
                        <tr>
                            <th><label data-error="error" data-success="right" for="total"> Total</label>
                            </th>
                            <td>
                                <div class="md-form m-0">
                                    <input name="total" id="total" data-value-type="number" min="0" type="number"
                                           required
                                           class="form-control validate m-0 ">
                                </div>
                            </td>
                        </tr>
                        <tr>
                            <th><label data-error="error" data-success="right" for="price"> Price</label>
                            </th>
                            <td>
                                <div class="md-form m-0">
                                    <input name="price" id="price" min="0" type="number"
                                           required
                                           class="form-control validate m-0 ">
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

<!--Double navigation-->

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

                    <a href="" class="white-text mx-3 text-uppercase ">danh sách chi tiết đơn hàng</a>

                    <div>
                        <button id="btn_show" type="button"
                                class="btn btn-outline-white btn-rounded btn-sm px-2">
                            <i class="fa-solid fa-plus"></i>
                        </button>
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
                                        <th>Tên điện thoại</th>
                                        <td class="font-weight-normal align-left-10 detail-name"></td>
                                    </tr>
                                    <tr>
                                        <th>Số lượng</th>
                                        <td class="font-weight-normal align-left-10 detail-quantity"></td>
                                    </tr>
                                    <tr>
                                        <th>Bộ nhớ</th>
                                        <td class="font-weight-normal align-left-10 detail-cap"></td>
                                    </tr>
                                    <tr>
                                        <th>Tổng tiền</th>
                                        <td class="font-weight-normal align-left-10 detail-price"></td>

                                    <tr>
                                        <th>Hình ảnh</th>
                                        <td class="font-weight-normal align-left-10 detail-thumbnail"><img width="70px"
                                                                                                           height="70px"
                                                                                                           src=""></td>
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
                                <th class="th-sm">
                                    name
                                </th>
                                <th class="th-lg">
                                    image
                                </th>
                                <th class="th-lg">
                                    total
                                </th>
                                <th class="th-lg">
                                    price
                                </th>
                                <th class="th-lg">

                                    create
                                </th>
                                <th class="th-lg">

                                    action
                                </th>
                            </tr>
                            </thead>
                            <!--Table head-->

                            <!--Table body-->
                            <tbody>
                            <% String id = request.getParameter("id");
                                List<ImportInvoiceDetail> ods = ImportInvoiceDetailDAO.getInstance().list(" and import_invoiceId = " + id, ImportInvoiceDetail.class, null, null, null, null);
                                if (ods != null && !ods.isEmpty()) {
                                    for (int i = 0; i < ods.size(); i++) {

                            %>
                            <tr>

                                <td><%=i%>
                                </td>
                                <td><%=ods.get(i)._phone().getPhoneCap2(CookieUntil.get("tinh", request)).buildName()%>
                                </td>
                                <td><img src="<%=ods.get(i)._phone().getThumbnail()%>" width="50px" height="50px"/>
                                </td>
                                <td><%=ods.get(i).getTotal()%>
                                </td>
                                <td>
                                    <%=ods.get(i).getPrice()%>
                                </td>
                                <td>
                                    <%=ods.get(i).getCreated_at()%>
                                    </br>
                                    <%=ods.get(i).getUpdated_at()%>
                                </td>
                                <td>
                                    <a><i val="<%=ods.get(i).getId()%>"
                                          class="fa-regular fa-eye"></i></a>
                                </td>

                            </tr>
                            <%
                                    }
                                }
                            %>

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

            getS($('#phone').val());

            function getS(va) {

                $.ajax({
                    type: 'GET',
                    url: "/api/get-import-invoice-detail?phoneId=" + va + "&import_invoiceId=<%=id%>"
                }).done(function (responseText) {
                    var st = "";
                    console.log(responseText)
                    var i = responseText['caps'];
                    i.forEach(function (item) {
                        st += '<option value="' + item.id + '">' + item.name + '</option>';
                    });
                    $('#cap').html("");
                    $('#cap').html(st);
                }).fail(function (jqXHR, status, error) {
                    if (jqXHR.status !== 500) {
                        warningAlert('Lỗi liệu lỗi');
                    } else warningAlert("Xảy ra lỗi. <br/>Vui lòng liên hệ Admin.");
                })

            }

            $('form#form').submit(function (event) {
                event.preventDefault();
                var form = $(this);
                var j = {};
                j = form.serializeJSON();
                j['import_invoiceId'] =<%=id%>;
                console.log(j)
                add(j, "/api/import-invoice-detail");
            });

            $('#phone').on('change', function (e) {
                getS($(this).val());
            });

            $('.mdb-select').materialSelect();
            $(' tbody').on('click', 'i.fa-eye', function () {
                view($(this).attr('val'));
            });


            function view(id) {
                $.ajax({
                    type: 'GET', url: "/api/import-invoice-detail?id=" + id


                }).done(function (responseText) {
                    $('#viewDetail').modal();
                    $('#viewDetail .detail-name').text(responseText.phone.name);
                    $('#viewDetail .detail-quantity').text(responseText.item.total);
                    $('#viewDetail .detail-cap').text(responseText.cap.cap + " " + responseText.cap.unit);
                    $('#viewDetail .detail-price').text(responseText.item.price);
                    $('#viewDetail .detail-thumbnail img').attr('src', responseText.phone.thumbnail);
                    $('#viewDetail .detail-created').text(responseText.item.created_at);
                    $('#viewDetail .detail-updated').text(responseText.item.updated_at);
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

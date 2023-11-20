<%@ page import="vn.edu.hcmuaf.fit.api.orders.OrderDAO" %>
<%@ page import="vn.edu.hcmuaf.fit.api.orders.Order" %>
<%@ page import="vn.edu.hcmuaf.fit.api.nhapxuat.ImportInvoice" %>
<%@ page import="vn.edu.hcmuaf.fit.api.nhapxuat.ImportInvoiceDAO" %>
<%@ page import="vn.edu.hcmuaf.fit.api.nhapxuat.chitietnhap.ImportInvoiceDetail" %>
<%@ page import="vn.edu.hcmuaf.fit.api.nhapxuat.chitietnhap.ImportInvoiceDetailDAO" %>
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
<!--/.Double navigation-->
<%
    String id = request.getParameter("id");
    ImportInvoiceDetail importInvoiceDetail =   ImportInvoiceDetailDAO.getInstance()
            .get(" and id=" + id, ImportInvoiceDetail.class, null).get();
%>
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

                    <a href="" class="white-text mx-3">Table name</a>

                    <div>
                        <button type="button" class="btn btn-outline-white btn-rounded btn-sm px-2">
                            <i class="fa-solid fa-rotate-left"></i>
                        </button>
                        <button type="button" class="btn btn-outline-white btn-rounded btn-sm px-2">
                            <i class="fa-solid fa-repeat"></i>
                        </button>
                        <button type="button" class="btn btn-outline-white btn-rounded btn-sm px-2">
                            <i class="fa-regular fa-floppy-disk"></i>
                        </button>
                    </div>

                </div>
                <!--/Card image-->

                <div class="px-4">

                    <div class="table-wrapper">
                        <!--Table-->
                        <table class="table table-hover">
                            <thead>

                            </thead>
                            <tbody>

                            <tr>
                                <th>import_invoiceId</th>
                                <td>
                                    <input id="import_invoiceId" type="text" name="import_invoiceId"
                                           value="<%= (importInvoiceDetail.getImport_invoiceId() != null) ? importInvoiceDetail.getImport_invoiceId() : "" %>"
                                           class="form-control">
                                    <label for="import_invoiceId"></label>
                                </td>
                            </tr>
                            <tr>
                                <th>total</th>
                                <td>
                                    <input id="total" type="text" name="total"
                                           value="<%= (importInvoiceDetail.getTotal() != null) ? importInvoiceDetail.getTotal() : "" %>"
                                           class="form-control">
                                    <label for="total"></label>
                                </td>
                            </tr>
                            <tr>
                                <th>price</th>
                                <td>
                                    <input id="price" type="text" name="price"
                                           value="<%= (importInvoiceDetail.getPrice() != null) ? importInvoiceDetail.getPrice() : "" %>"
                                           class="form-control">
                                    <label for="price"></label>
                                </td>
                            </tr>
                            <tr>
                                <th>date_of</th>
                                <td>
                                    <input id="date_of" type="text" name="date_of"
                                           value="<%= (importInvoiceDetail.getDate_of() != null) ? importInvoiceDetail.getDate_of() : "" %>"
                                           class="form-control">
                                    <label for="date_of"></label>
                                </td>
                            </tr>
                            <tr>
                                <th>phoneColor</th>
                                <td>
                                    <input id="phoneColor" type="text" name="phoneColor"
                                           value="<%= (importInvoiceDetail.getPhoneColor() != null) ? importInvoiceDetail.getPhoneColor() : "" %>"
                                           class="form-control">
                                    <label for="phoneColor"></label>
                                </td>
                            </tr>
                            <tr>
                                <th>phoneId</th>
                                <td>
                                    <input id="phoneId" type="text" name="phoneId"
                                           value="<%= (importInvoiceDetail.getPhoneId() != null) ? importInvoiceDetail.getPhoneId() : "" %>"
                                           class="form-control">
                                    <label for="phoneId"></label>
                                </td>
                            </tr>
                            <tr>
                                <th>capId</th>
                                <td>
                                    <input id="capId" type="text" name="capId"
                                           value="<%= (importInvoiceDetail.getCapId() != null) ? importInvoiceDetail.getCapId() : "" %>"
                                           class="form-control">
                                    <label for="capId"></label>
                                </td>
                            </tr>

                            </tbody>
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
    <script>
        $(document).ready(function () {
            // SideNav Initialization
            $(".button-collapse").sideNav({
                slim: true
            });
            new WOW().init();

            $('#dtBasicExample').DataTable();
            $('.dataTables_length').addClass('bs-select');


        })
    </script>
</content>
</body>

</html>

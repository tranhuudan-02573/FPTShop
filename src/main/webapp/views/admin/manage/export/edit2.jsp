<%@ page import="vn.edu.hcmuaf.fit.api.orders.OrderDAO" %>
<%@ page import="vn.edu.hcmuaf.fit.api.orders.Order" %>
<%@ page import="vn.edu.hcmuaf.fit.api.nhapxuat.ImportInvoice" %>
<%@ page import="vn.edu.hcmuaf.fit.api.nhapxuat.ImportInvoiceDAO" %>
<%@ page import="vn.edu.hcmuaf.fit.api.nhapxuat.ExportInvoice" %>
<%@ page import="vn.edu.hcmuaf.fit.api.nhapxuat.ExportInvoiceDAO" %>
<%@ page import="vn.edu.hcmuaf.fit.api.nhapxuat.chitietxuat.ExportInvoiceDetail" %>
<%@ page import="vn.edu.hcmuaf.fit.api.nhapxuat.chitietxuat.ExportInvoiceDetailDAO" %>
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
    ExportInvoiceDetail exportInvoice =   ExportInvoiceDetailDAO.getInstance().get(" and id=" + id, ExportInvoiceDetail.class, null).get();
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
                                <th>agencyId</th>
                                <td>
                                    <input id="agencyId" type="text" name="agencyId"
                                           value="<%= (exportInvoice.getAgencyId() != null) ? exportInvoice.getAgencyId() : "" %>"
                                           class="form-control">
                                    <label for="agencyId"></label>
                                </td>
                            </tr>
                            <tr>
                                <th>total</th>
                                <td>
                                    <input id="total" type="text" name="total"
                                           value="<%= (exportInvoice.getTotal() != null) ? exportInvoice.getTotal() : "" %>"
                                           class="form-control">
                                    <label for="total"></label>
                                </td>
                            </tr>
                            <tr>
                                <th>userId</th>
                                <td>
                                    <input id="userId" type="text" name="userId"
                                           value="<%= (exportInvoice.getUserId() != null) ? exportInvoice.getUserId() : "" %>"
                                           class="form-control">
                                    <label for="userId"></label>
                                </td>
                            </tr>
                            <tr>
                                <th>price</th>
                                <td>
                                    <input id="price" type="text" name="price"
                                           value="<%= (exportInvoice.getPrice() != null) ? exportInvoice.getPrice() : "" %>"
                                           class="form-control">
                                    <label for="price"></label>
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

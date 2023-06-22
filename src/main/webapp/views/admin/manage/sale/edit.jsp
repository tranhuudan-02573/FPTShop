<%@ page import="vn.edu.hcmuaf.fit.controller.api.sales.Sale" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.sales.SaleDAO" %>
<%@ page import="java.sql.Timestamp" %>
<%@ page import="java.util.List" %>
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
    String ids = request.getParameter("id");
    Sale sale = new SaleDAO().get(" and id = " + ids, Sale.class, null).get();


    List<String> errors = (List<String>) request.getAttribute("errors");

    String desc = (String) request.getAttribute("desc");
    Timestamp start = (Timestamp) request.getAttribute("start");
    Timestamp end = (Timestamp) request.getAttribute("end");
    String value = (String) request.getAttribute("value");

%>
<!--Double navigation-->
<!--/.Double navigation-->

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
                    <a href="" class="white-text mx-3 text-uppercase ">sửa thông tin khuyến mãi</a>
                    <div>
                        <button type="button" class="btn btn-outline-white btn-rounded btn-sm px-2">
                            <i class="fa-solid fa-rotate-left"></i>
                        </button>
                        <button type="button" class="btn btn-outline-white btn-rounded btn-sm px-2">
                            <i class="fa-solid fa-repeat"></i>
                        </button>
                        <button type="button" onclick="$('form#form').submit()"
                                class="btn btn-outline-white btn-rounded btn-sm px-2">
                            <i class="fa-regular fa-floppy-disk"></i>
                        </button>
                    </div>

                </div>
                <!--/Card image-->

                <div class="px-4">

                    <div class="table-wrapper">
                        <!--Table-->
                        <table class="table table-hover border">
                            <thead>

                            </thead>
                            <tbody>
                            <form id="form" method="post" action="/admin/api/sale" enctype="multipart/form-data">
                                <tr>
                                    <input name="id" type="hidden" value="<%=sale.getId()%>">
                                    <input name="action" type="hidden" value="edit">

                                    <th>Name</th>
                                    <td><!-- Material outline counter input -->
                                        <input id="name" type="text" name="name" class="form-control"
                                               value="<%=(sale.getName()!=null)?sale.getName():""%>">
                                        <label for="name"></label>
                                </tr>
                                <tr>
                                    <th>Desc</th>
                                    <td><input id="desc" type="text" name="desc" class="form-control"
                                               value="<%=(sale.getDesc()!=null)?sale.getDesc():""%>">
                                        <label for="desc"></label></td>
                                </tr>
                                <tr>
                                    <th>start</th>
                                    <td><input
                                            id="start"
                                            type="datetime-local"
                                            name="start_at"
                                            value="<%=(sale.getEnd_at()!=null)?sale.getEnd_at():""%>"/></td>
                                </tr>
                                <tr>
                                    <th>end</th>
                                    <td><input
                                            id="end"
                                            type="datetime-local"
                                            name="end_at"
                                            value="<%=(sale.getEnd_at()!=null)?sale.getEnd_at():""%>"/></td>
                                </tr>
                                <tr>
                                    <th>img</th>
                                    <td>

                                        <img width="50" height="50" id="image"
                                             src="<%= (sale.getImg()!=null)?sale.getImg():"" %>"
                                             class="w-full h-full align-middle"/>

                                        <input name="avatar" type="file" required
                                               value="<%=(sale.getImg()!=null)?sale.getImg():""%>" id="image-upload"
                                               accept=".png, .jpg, .jpeg"
                                        />
                                    </td>
                                </tr>

                                <tr>
                                    <th>Value</th>
                                    <td><input id="value" data-value-type="number" name="value" class="form-control"
                                               value="<%=(sale.getValue()!=null)?sale.getValue():""%>">
                                        <label for="value"></label></td>
                                </tr>

                                </tr>
                                <button type="submit"> edit</button>

                            </form>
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
        var file;
        $("#image-upload").on('change', function (e) {
            if (file) {
                URL.revokeObjectURL(file.preview);
            }
            file = e.target.files[0];
            file.preview = URL.createObjectURL(file);
            $("#image").attr("src", file.preview);
        })
    </script>
</content>
</body>

</html>

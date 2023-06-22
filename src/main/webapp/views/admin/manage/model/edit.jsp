<%@ page import="vn.edu.hcmuaf.fit.controller.api.models.Model" %>
<%@ page import="java.util.List" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.brands.Brand" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.models.ModelDAO" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.brands.BrandDAO" %>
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
    Model model = new ModelDAO().get(" and id = " + ids, Model.class, null).get();
    List<Brand> listBrand = new BrandDAO().list("", Brand.class, null, null, null, null);

    String brandId = (String) request.getAttribute("brandId");

    List<String> errors = (List<String>) request.getAttribute("errors");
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
                    <a href="" class="white-text mx-3 text-uppercase ">sửa thông tin kiểu điện thoại</a>
                    <div>
                        <button type="button" class="btn btn-outline-white btn-rounded btn-sm px-2">
                            <i class="fa-solid fa-rotate-left"></i>
                        </button>
                        <button type="button" class="btn btn-outline-white btn-rounded btn-sm px-2">
                            <i class="fa-solid fa-repeat"></i>
                        </button>
                    </div>

                </div>
                <!--/Card image-->

                <div class="px-4">
                    <%

                        if (errors != null && !errors.isEmpty()) { %>
                    <div class="alert alert-warning alert-dismissible fade show" role="alert">
                        <% for (String error : errors) { %> <strong><%= error %>
                    </strong> <br> <% } %>
                        <button type="button" class="close" data-dismiss="alert"
                                aria-label="Close">
                            <span aria-hidden="true">&times;</span>
                        </button>
                    </div>
                    <%
                        }

                    %>
                    <form id="form" method="post" action="/admin/api/model" enctype="multipart/form-data">
                        <table class="table table-hover border">
                            <thead>

                            </thead>
                            <tbody>
                            <input name="id" type="hidden" value="<%=model.getId()%>">
                            <input name="action" type="hidden" value="edit">
                            <tr>
                                <th>name</th>
                                <td><!-- Material outline counter input -->
                                    <input id="name" type="text" name="name" class="form-control"
                                           value="<%= (model.getName()!=null)?model.getName():"" %>">
                                    <label for="name"></label>
                            </tr>
                            <tr>
                                <th>img</th>
                                <td>

                                    <img width="50" height="50" id="image"
                                         src="<%= (model.getImg()!=null)?model.getImg():"" %>"
                                         class="w-full h-full align-middle"/>

                                    <input name="avatar" type="file" required
                                           value="<%=(model.getImg()!=null)?model.getImg():""%>" id="image-upload"
                                           accept=".png, .jpg, .jpeg"
                                    />
                            </tr>

                            <tr>
                                <th>bandId</th>
                                <td>
                                    <select data-value-type="number" class="mdb-select md-form" name="brandId">
                                        <%

                                            for (Brand pc : listBrand
                                            ) {
                                        %>
                                        <option value="<%=pc.getId()%>" <%=(pc.getId() == model.getBrandId() ? "selected" : "")%> ><%=pc.getName()%>
                                        </option>
                                        <%
                                            }
                                        %>
                                    </select>
                                </td>
                            </tr>
                            <button type="submit"> edit</button>
                            </tbody>
                        </table>
                    </form>
                </div>

            </div>
            <!-- Table with panel -->
        </div>

    </div>
</main>
<content tag="local_script">
    <script>
        $(document).ready(function () {
            $('.mdb-select').materialSelect();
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

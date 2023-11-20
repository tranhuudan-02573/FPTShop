<%@ page import="vn.edu.hcmuaf.fit.api.brands.Brand" %>
<%@ page import="vn.edu.hcmuaf.fit.api.brands.BrandDAO" %>
<%@ page import="vn.edu.hcmuaf.fit.api.agency.AgencyDAO" %>
<%@ page import="vn.edu.hcmuaf.fit.api.agency.Agency" %>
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
    Agency agency = AgencyDAO.getInstance().get("and id = " + ids, Agency.class, null).get();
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
                    <a href="" class="white-text mx-3 text-uppercase ">sửa thông tin hãng điện thoại</a>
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
                    <form id="form">

                        <div class="table-wrapper">
                            <!--Table-->
                            <table class="table table-hover border">
                                <thead>

                                </thead>
                                <tbody>

                                <tr>
                                    <th>name</th>
                                    <td><!-- Material outline counter input -->
                                        <input id="name" type="text" name="name"
                                               value="<%=(agency.getName()!=null)?agency.getName():""%>"
                                               class="form-control">
                                        <label for="name"></label>
                                </tr>
                                <tr>
                                    <th>userId</th>
                                    <td>
                                        <input id="userId" type="text" name="userId"
                                               value="<%= (agency.getUserId() != null) ? agency.getUserId() : "" %>"
                                               class="form-control">
                                        <label for="userId"></label>
                                    </td>
                                </tr>
                                <tr>
                                    <th>address</th>
                                    <td>
                                        <input id="address" type="text" name="address"
                                               value="<%= (agency.getAddress() != null) ? agency.getAddress() : "" %>"
                                               class="form-control">
                                        <label for="address"></label>
                                    </td>
                                </tr>
                                <tr>
                                    <th>phone</th>
                                    <td>
                                        <input id="phone" type="text" name="phone"
                                               value="<%= (agency.getPhone() != null) ? agency.getPhone() : "" %>"
                                               class="form-control">
                                        <label for="phone"></label>
                                    </td>
                                </tr>
                                <tr>
                                    <th>email</th>
                                    <td>
                                        <input id="email" type="email" name="email"
                                               value="<%= (agency.getEmail() != null) ? agency.getEmail() : "" %>"
                                               class="form-control">
                                        <label for="email"></label>
                                    </td>
                                </tr>
                                <tr>
                                    <th>provinceID</th>
                                    <td>
                                        <input id="provinceID" type="text" name="provinceID"
                                               value="<%= (agency.getProvinceID() != null) ? agency.getProvinceID() : "" %>"
                                               class="form-control">
                                        <label for="provinceID"></label>
                                    </td>
                                </tr>
                                <tr>
                                    <th>districtID</th>
                                    <td>
                                        <input id="districtID" type="text" name="districtID"
                                               value="<%= (agency.getDistrictID() != null) ? agency.getDistrictID() : "" %>"
                                               class="form-control">
                                        <label for="districtID"></label>
                                    </td>
                                </tr>
                                <tr>
                                    <th>wardCode</th>
                                    <td>
                                        <input id="wardCode" type="text" name="wardCode"
                                               value="<%= (agency.getWardCode() != null) ? agency.getWardCode() : "" %>"
                                               class="form-control">
                                        <label for="wardCode"></label>
                                    </td>
                                </tr>

                                </tbody>
                            </table>
                            <!--Table-->
                        </div>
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

            $('form#form').submit(function (event) {
                event.preventDefault();
                var form = $(this);
                var j = {};
                j = form.serializeJSON();
                j['id'] = <%=agency.getId()%>;
                update(j, "/api/agency");
            });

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

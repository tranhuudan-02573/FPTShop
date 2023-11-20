<%@ page import="vn.edu.hcmuaf.fit.api.colors.Color" %>
<%@ page import="vn.edu.hcmuaf.fit.api.colors.ColorDAO" %>
<%@ page import="vn.edu.hcmuaf.fit.api.customer.Customer" %>
<%@ page import="vn.edu.hcmuaf.fit.api.customer.CustomerDAO" %>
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

<!--Main Layout-->
<main class="mt-1">
    <div class="container-fluid panel-scroll">
        <%
            String ids = request.getParameter("id");

            Customer customer =   CustomerDAO.getInstance().get(" and id = " + ids, Customer.class, null).get();
        %>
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
                    <a href="" class="white-text mx-3 text-uppercase ">sửa thông tin người dùng</a>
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
                        <table class="table table-hover border">
                            <thead>

                            </thead>
                            <tbody>

                            <tr>
                                <th>name</th>
                                <td>
                                    <input id="name" type="text" name="name"
                                           value="<%= (customer.getName() != null) ? customer.getName() : "" %>"
                                           class="form-control">
                                    <label for="name"></label>
                                </td>
                            </tr>
                            <tr>
                                <th>gender</th>
                                <td>
                                    <label class="radio-inline">
                                        <input type="radio" name="gender"
                                               value="true" <%=(customer.getGender() != null && customer.getGender()) ? "checked" : ""%>>
                                        Male
                                    </label>
                                    <label class="radio-inline">
                                        <input type="radio" name="gender"
                                               value="false" <%=(customer.getGender() != null && !customer.getGender()) ? "checked" : ""%>>
                                        Female
                                    </label>
                                </td>
                            </tr>
                            <tr>
                                <th>phone</th>
                                <td>
                                    <input id="phone" type="text" name="phone"
                                           value="<%= (customer.getPhone() != null) ? customer.getPhone() : "" %>"
                                           class="form-control">
                                    <label for="phone"></label>
                                </td>
                            </tr>
                            <tr>
                                <th>email</th>
                                <td>
                                    <input id="email" type="text" name="email"
                                           value="<%= (customer.getEmail() != null) ? customer.getEmail() : "" %>"
                                           class="form-control">
                                    <label for="email"></label>
                                </td>
                            </tr>
                            <tr>
                                <th>address</th>
                                <td>
                                    <input id="address" type="text" name="address"
                                           value="<%= (customer.getAddress() != null) ? customer.getAddress() : "" %>"
                                           class="form-control">
                                    <label for="address"></label>
                                </td>
                            </tr>


                            </tbody>
                        </table>
                    </form>
                </div>

            </div>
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
                j['id'] = <%=customer.getId()%>;
                update(j, "/api/customer");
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

<%@ page import="vn.edu.hcmuaf.fit.api.brands.Brand" %>
<%@ page import="vn.edu.hcmuaf.fit.api.brands.BrandDAO" %>
<%@ page import="vn.edu.hcmuaf.fit.api.agency.AgencyDAO" %>
<%@ page import="vn.edu.hcmuaf.fit.api.agency.Agency" %>
<%@ page import="vn.edu.hcmuaf.fit.api.reviews.Review" %>
<%@ page import="vn.edu.hcmuaf.fit.api.reviews.ReviewDAO" %>
<%@ page import="vn.edu.hcmuaf.fit.api.reviewers.Reviewer" %>
<%@ page import="vn.edu.hcmuaf.fit.api.reviewers.ReviewerDAO" %>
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
    Reviewer reviewer =   ReviewerDAO.getInstance()
            .get(" and id=" + ids, Reviewer.class, null).get();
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
                                    <td>
                                        <input id="name" type="text" name="name"
                                               value="<%= (reviewer.getName() != null) ? reviewer.getName() : "" %>"
                                               class="form-control">
                                        <label for="name"></label>
                                    </td>
                                </tr>
                                <tr>
                                    <th>email</th>
                                    <td>
                                        <input id="email" type="email" name="email"
                                               value="<%= (reviewer.getEmail() != null) ? reviewer.getEmail() : "" %>"
                                               class="form-control">
                                        <label for="email"></label>
                                    </td>
                                </tr>
                                <tr>
                                    <th>phone</th>
                                    <td>
                                        <input id="phone" type="text" name="phone"
                                               value="<%= (reviewer.getPhone() != null) ? reviewer.getPhone() : "" %>"
                                               class="form-control">
                                        <label for="phone"></label>
                                    </td>
                                </tr>
                                <tr>
                                    <th>gender</th>
                                    <td>
                                        <label class="form-check-label">
                                            <input class="form-check-input" type="radio" name="gender"
                                                   value="true" <%= (reviewer.getGender() != null && reviewer.getGender()) ? "checked" : "" %>>
                                            Male
                                        </label>
                                        <label class="form-check-label">
                                            <input class="form-check-input" type="radio" name="gender"
                                                   value="false" <%= (reviewer.getGender() != null && !reviewer.getGender()) ? "checked" : "" %>>
                                            Female
                                        </label>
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
                j['id'] = <%=reviewer.getId()%>;
                update(j, "/api/reviewer");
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

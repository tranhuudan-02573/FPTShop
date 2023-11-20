<%@ page import="vn.edu.hcmuaf.fit.api.brands.Brand" %>
<%@ page import="vn.edu.hcmuaf.fit.api.brands.BrandDAO" %>
<%@ page import="vn.edu.hcmuaf.fit.api.agency.AgencyDAO" %>
<%@ page import="vn.edu.hcmuaf.fit.api.agency.Agency" %>
<%@ page import="vn.edu.hcmuaf.fit.api.reviews.Review" %>
<%@ page import="vn.edu.hcmuaf.fit.api.reviews.ReviewDAO" %>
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
    Review review =   ReviewDAO.getInstance()
            .get(" and id=" + ids, Review.class, null).get();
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
                                    <th>content</th>
                                    <td>
                                        <textarea id="content" name="content" class="form-control"><%= (review.getContent() != null) ? review.getContent() : "" %></textarea>
                                        <label for="content"></label>
                                    </td>
                                </tr>
                                <tr>
                                    <th>star</th>
                                    <td>
                                        <input id="star" type="number" name="star"
                                               value="<%= (review.getStar() != null) ? review.getStar() : "" %>"
                                               class="form-control">
                                        <label for="star"></label>
                                    </td>
                                </tr>
                                <tr>
                                    <th>userId</th>
                                    <td>
                                        <input id="userId" type="text" name="userId"
                                               value="<%= (review.getUserId() != null) ? review.getUserId() : "" %>"
                                               class="form-control">
                                        <label for="userId"></label>
                                    </td>
                                </tr>
                                <tr>
                                    <th>phoneId</th>
                                    <td>
                                        <input id="phoneId" type="text" name="phoneId"
                                               value="<%= (review.getPhoneId() != null) ? review.getPhoneId() : "" %>"
                                               class="form-control">
                                        <label for="phoneId"></label>
                                    </td>
                                </tr>
                                <tr>
                                    <th>reviewerId</th>
                                    <td>
                                        <input id="reviewerId" type="text" name="reviewerId"
                                               value="<%= (review.getReviewerId() != null) ? review.getReviewerId() : "" %>"
                                               class="form-control">
                                        <label for="reviewerId"></label>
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
                j['id'] = <%=review.getId()%>;
                update(j, "/api/review");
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

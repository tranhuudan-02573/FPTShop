<%@ page import="vn.edu.hcmuaf.fit.api.colors.Color" %>
<%@ page import="vn.edu.hcmuaf.fit.api.endows.Endow" %>
<%@ page import="vn.edu.hcmuaf.fit.api.endows.EndowDAO" %>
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
            String id = request.getParameter("id");
            Endow promot = EndowDAO.getInstance()
                    .get(" and id = " + id, Endow.class, null).get();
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
                                           value="<%= (promot.getName() != null) ? promot.getName() : "" %>"
                                           class="form-control">
                                    <label for="name"></label>
                                </td>
                            </tr>
                            <tr>
                                <th>end_at</th>
                                <td>
                                    <input id="end_at" type="text" name="end_at"
                                           value="<%= (promot.getEnd_at() != null) ? promot.getEnd_at().toString() : "" %>"
                                           class="form-control">
                                    <label for="end_at"></label>
                                </td>
                            </tr>
                            <tr>
                                <th>start_at</th>
                                <td>
                                    <input id="start_at" type="text" name="start_at"
                                           value="<%= (promot.getStart_at() != null) ? promot.getStart_at().toString() : "" %>"
                                           class="form-control">
                                    <label for="start_at"></label>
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
                j['id'] = <%=promot.getId()%>;
                update(j, "/api/endow");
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

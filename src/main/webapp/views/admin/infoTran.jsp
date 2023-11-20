<%@ page import="vn.edu.hcmuaf.fit.until.SessionUntil" %>
<%@ page import="vn.edu.hcmuaf.fit.constant.Variable" %>
<%@ page import="vn.edu.hcmuaf.fit.api.users.User" %>
<%@ page import="java.util.List" %>
<%@ page import="vn.edu.hcmuaf.fit.api.brands.Brand" %>
<%@ page import="vn.edu.hcmuaf.fit.helper.format.FormatTime" %>
<%@ page import="vn.edu.hcmuaf.fit.config.transport.UTransport" %>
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

<!--/.Double navigation-->
<main class="mt-1">
    <%
        UTransport tranport = (UTransport) request.getAttribute("transport");

    %>
    <div class="container-fluid panel-scroll">

        <div id="container">
            <div class="row col col-12 col-sm-12 col-md-12 col-lg-12 ml-auto mr-auto float-none pl-1 pr-0">
                <div class="col col-12 p-0">
                    <div class="card card-cascade narrower ml-2 mr-2 mb-1 ">
                        <div class="view view-cascade gradient-card-header blue-gradient   ">
                            <div class="text-center w-100 text-uppercase"> THÔNG TIN TÀI KHOẢN VẬN CHUYỂN</div>
                        </div>

                        <div class="card-body">
                            <div class="row w-100 mx-auto">
                                <div class="col-12">

                                    <!-- Grid row -->
                                    <div class="form-row">
                                        <!-- Grid column -->
                                        <div class="col-md-6">
                                            <!-- Material input -->
                                            <div class="md-form form-group">
                                                <input type="text"
                                                       value="<%=tranport.getId()%>"
                                                       disabled
                                                       class="form-control validate" id="id">
                                                <label data-error="wrong" data-success="right" for="id">ID</label>
                                            </div>
                                        </div>
                                        <div class="col-md-6">
                                            <!-- Material input -->
                                            <div class="md-form form-group">
                                                <input type="text"
                                                       value="<%=tranport.getEmail()%>"
                                                       disabled
                                                       class="form-control validate" id="email">
                                                <label data-error="wrong" data-success="right" for="email">email</label>
                                            </div>
                                        </div>
                                        <div class="col-md-6">
                                            <!-- Material input -->
                                            <div class="md-form form-group">
                                                <input type="text"
                                                       value="<%=tranport.getName()%>"
                                                       disabled
                                                       class="form-control validate" id="name">
                                                <label data-error="wrong" data-success="right" for="name">Name</label>
                                            </div>
                                        </div>
                                        <div class="col-md-6">
                                            <!-- Material input -->
                                            <div class="md-form form-group">
                                                <input type="text"
                                                       value="<%=tranport.getEmailVerifiedAt()%>"
                                                       disabled
                                                       class="form-control validate" id="vA">
                                                <label data-error="wrong" data-success="right" for="vA">verified email
                                                    at</label>
                                            </div>
                                        </div>
                                        <div class="col-md-6">
                                            <!-- Material input -->
                                            <div class="md-form form-group">
                                                <input type="text"
                                                       value="<%=tranport.getCreated_at()%>"
                                                       disabled
                                                       class="form-control validate" id="created">
                                                <label data-error="wrong" data-success="right" for="created">create
                                                    at</label>
                                            </div>
                                        </div>
                                        <div class="col-md-6">
                                            <!-- Material input -->
                                            <div class="md-form form-group">
                                                <input type="text"
                                                       value="<%=tranport.getUpdated_at()%>"
                                                       disabled
                                                       class="form-control validate" id="updated">
                                                <label data-error="wrong" data-success="right" for="updated">update
                                                    at</label>
                                            </div>
                                        </div>

                                    </div>
                                    <!-- Grid row -->
                                </div>

                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

</main>
<content tag="local_script">


    <script src="/js/admin/form.js"></script>
    <script>
        $(document).ready(function () {

            $('.mdb-select').materialSelect();

            // SideNav Initialization

            $('#tableData').DataTable();


        })
    </script>
</content>
</body>

</html>

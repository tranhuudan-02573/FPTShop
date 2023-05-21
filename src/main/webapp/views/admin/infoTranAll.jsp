<%@ page import="vn.edu.hcmuaf.fit.until.SessionUntil" %>
<%@ page import="vn.edu.hcmuaf.fit.constant.Variable" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.users.User" %>
<%@ page import="java.util.List" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.brands.Brand" %>
<%@ page import="vn.edu.hcmuaf.fit.helper.FormatTime" %>
<%@ page import="vn.edu.hcmuaf.fit.common.UTransport" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.transport.TransportModel" %>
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
        List<TransportModel> transportModels = (List<TransportModel>) request.getAttribute("transport");
    %>
    <div class="container-fluid panel-scroll">

        <div id="container">
            <div class="row col col-12 col-sm-12 col-md-12 col-lg-12 ml-auto mr-auto float-none pl-1 pr-0">
                <div class="col col-12 p-0">
                    <div class="card card-cascade narrower ml-2 mr-2 mb-1 ">
                        <div class="view view-cascade gradient-card-header blue-gradient   ">
                            <div class="text-center w-100 text-uppercase"> DANH SÁCH TÀI KHOẢN VẬN CHUYỂN</div>
                        </div>

                        <div class="card-body">
                            <div class="row w-100 mx-auto">
                                <%

                                    for (TransportModel tran : transportModels
                                    ) {
                                %>
                                <div class="col-4 p-4">
                                    <div class="custom-control custom-switch">
                                        <div class="form-check form-check-inline">
                                            <input type="radio" value="1"
                                                   data-unchecked-value="0" class="form-check-input"
                                                   id="customSwitches-<%=tran.getId()%>"
                                                   name="gender" value="true" <%=tran.getActive()?"checked":""%>
                                                   data-value-type="number">
                                            <label class="form-check-label"
                                                   for="customSwitches-<%=tran.getId()%>"><%=tran.getEmail()%>
                                            </label>
                                        </div>
                                    </div>
                                </div>
                                <%}%>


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

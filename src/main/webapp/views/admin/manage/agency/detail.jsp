<%@ page import="vn.edu.hcmuaf.fit.controller.api.brands.Brand" %>
<%@ page import="java.util.List" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.promots.Promot" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.reviews.Review" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.agency.Agency" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.agency.AgencyDAO" %>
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
    String id = request.getParameter("id");


%>
<!--Double navigation-->

<!--Main Layout-->
<main class="mt-1">
    <div class="container-fluid panel-scroll">

        <div id="container">

            <a href="/admin/manage/agency/export?id=<%=request.getParameter("id")%>"> xuất kho </a>
            <a href="/admin/manage/agency/import?id=<%=request.getParameter("id")%>"> nhập kho </a>


        </div>

    </div>
</main>
</body>

</html>

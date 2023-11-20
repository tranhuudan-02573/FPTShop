<%@ page import="vn.edu.hcmuaf.fit.api.users.User" %>
<%@ page import="java.util.List" %>
<%@ page import="vn.edu.hcmuaf.fit.api.brands.Brand" %>
<%@ page import="vn.edu.hcmuaf.fit.api.caps.Cap" %>
<%@ page import="vn.edu.hcmuaf.fit.api.models.Model" %>
<%@ page import="vn.edu.hcmuaf.fit.until.SessionUntil" %>
<%@ page import="vn.edu.hcmuaf.fit.constant.Variable" %>
<%@ page import="vn.edu.hcmuaf.fit.helper.format.FormatTime" %>
<%@ page import="vn.edu.hcmuaf.fit.commnon.Log" %>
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

                    <a href="" class="white-text mx-3 text-uppercase ">danh sách Log</a>
                    <div>
                        <button type="button"
                                class="btn btn-outline-white btn-rounded btn-sm px-2">
                            <i class="fa-solid fa-rotate-left"></i>
                        </button>
                        <button type="button" id="exportjson" class="btn btn-outline-white btn-rounded btn-sm px-2">
                            <i class="fa-solid fa-file-arrow-down"></i>
                        </button>
                        <button type="button" id="exportcsv" class="btn btn-outline-white btn-rounded btn-sm px-2">
                            <i class="fa-solid fa-file-csv"></i>
                        </button>
                        <button type="button" id="exportpdf" class="btn btn-outline-white btn-rounded btn-sm px-2">
                            <i class="fa-solid fa-file-pdf"></i>
                        </button>
                        <button type="button" id="delete-log-all" class="btn btn-outline-white btn-rounded btn-sm px-2">
                            <i class="fa-solid fa-trash-can"></i>
                        </button>

                    </div>

                </div>
                <!--/Card image-->

                <!-- Modal: modalCart -->
                <div class="px-4">

                    <div class="table-wrapper">
                        <!--Table-->
                        <table id="detail" class="table border table-hover mb-0">

                            <!--Table head-->
                            <thead>
                            <tr>
<%--                                <th>--%>
<%--                                    <input class="form-check-input" type="checkbox" id="checkbox">--%>
<%--                                    <label class="form-check-label" for="checkbox" class="mr-2 label-table"></label>--%>
<%--                                </th>--%>
<%--                                <th class="th-sm">--%>
<%--                                    #--%>
<%--                                </th>--%>
                                <th class="th-lg">
                                    action
                                </th>
                                <th class="th-lg">
                                    level
                                </th>
                                <th class="th-lg">
                                    content
                                </th>
                                <th class="th-lg">
                                    created_at
                                </th>
                                <th class="th-lg">

                                    method
                                </th>
                                <th class="th-lg">

                                    url
                                </th>

                            </tr>
                            </thead>
                            <!--Table head-->

                            <!--Table body-->
                            <tbody>
                            </tbody>
                            <!--Table body-->
                        </table>
                        <!--Table-->
                    </div>

                </div>

            </div>
            <!-- Table with panel -->
        </div>

    </div>
</main>
<!-- Central Modal Medium Success -->
<content tag="local_script">
    <script src="/src/js/admin/form.js"></script>
    <script>
        $(document).ready(function () {
            // $('#example').DataTable({
            //     processing: true,
            //     serverSide: true,
            //     ajax: '/lab5-1/manage/product/get-data',
            //     columns: [
            //         {data: 'id', name: 'id'},
            //         {data: 'name', name: 'name'},
            //         {data: 'price', name: 'price'},
            //         {data: 'description', name: 'description'},
            //         {data: 'img', name: 'image'},
            //         {data: 'sellPrice', name: 'category_id'},
            //         {data: 'quantity', name: 'created_at'},
            //         {data: 'status', name: 'action'}
            //     ]
            // });


            $('#detail').DataTable({
                processing: true,
                serverSide: true,
                ajax: '/manage/product/get-data',
                columns: [
                    // {data: 'id', name: 'id'},
                    {data: 'level', name: 'level'},
                    {data: 'url', name: 'url'},
                    {data: 'content', name: 'content'},
                    {data: 'method', name: 'method'},
                    // {data: 'src', name: 'src'},
                    // {data: 'ip', name: 'ip'},
                    {data: 'created_at', name: 'created_at'},
                    {data: 'updated_at', name: 'updated_at'}
                    // {
                    //     data: '', name: 'action', render: function (data, type, row) {
                    //         return (data == 0 ? '<i class="fa fa-minus-circle text-danger" aria-hidden="true"></i>' : '<i class="fa fa-check text-primary" aria-hidden="true"></i>')
                    //             + '<i class="fa fa-trash  del text-danger" aria-hidden="true"></i>';
                    //     }
                    // }
                ]
            });
            $('#example tbody').on('click', '.del', function () {
                alert(123);
            });
        });
    </script>
</content>
</body>

</html>

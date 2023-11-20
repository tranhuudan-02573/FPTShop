<%@ page import="vn.edu.hcmuaf.fit.api.phoneColor.PhoneColor" %>
<%@ page import="java.util.List" %>
<%@ page import="vn.edu.hcmuaf.fit.api.phones.Phone" %>
<%@ page import="vn.edu.hcmuaf.fit.api.brands.Brand" %>
<%@ page import="vn.edu.hcmuaf.fit.api.colors.Color" %>
<%@ page import="vn.edu.hcmuaf.fit.api.phoneColor.PhoneColorDAO" %>
<%@ page import="vn.edu.hcmuaf.fit.api.phones.PhoneDAO" %>
<%@ page import="java.util.Map" %>
<%@ page import="java.util.HashMap" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="vn.edu.hcmuaf.fit.api.colors.ColorDAO" %>
<%@ page import="vn.edu.hcmuaf.fit.api.imageColor.ImageColor" %>
<%@ page import="vn.edu.hcmuaf.fit.api.imageColor.ImageColorDAO" %>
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

<% String id = request.getParameter("id");


    List<ImageColor> phoneColors =   ImageColorDAO.getInstance().list(" and phone_colorId =" + id, ImageColor.class, null, null, null, null);


%>
<div class="modal fade" id="viewDetail" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel"
     aria-hidden="true">
    <div class="modal-dialog-scrollable modal-dialog modal-lg" role="document">
        <div class="modal-content">
            <!--Header-->
            <div class="modal-header">
                <h4 class="modal-title" id="myModalLabel">thông tin chi tiết</h4>
                <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                    <span aria-hidden="true">×</span>
                </button>
            </div>
            <!--Body-->

            <div class="modal-body">

                <table class="table table-hover border">
                    <thead>

                    </thead>
                    <tbody>

                    <tr>
                        <th>phoneId</th>
                        <td class="font-weight-normal align-left-10 detail-phoneId"></td>
                    </tr>
                    <tr>
                        <th>colorId</th>
                        <td class="font-weight-normal align-left-10 detail-colorId"></td>
                    </tr>
                    <tr>
                        <th>img</th>
                        <td class="font-weight-normal align-left-10 detail-img"></td>
                    </tr>
                    <tr>
                        <th>total</th>
                        <td class="font-weight-normal align-left-10 detail-total"></td>
                    </tr>
                    <tr>

                        <th>created_at</th>
                        <td class="font-weight-normal align-left-10 detail-created"></td>
                    </tr>
                    <tr>
                        <th> updated_at</th>
                        <td class="font-weight-normal align-left-10 detail-updated"></td>
                    </tr>
                    <tr>
                    </tbody>
                </table>

            </div>
            <!--Footer-->
            <div class="modal-footer">
                <button type="button" class="btn btn-outline-default text-uppercase" id="delete" val="" val2="">
                    close
                </button>
                <a href="" id="edit" class="btn btn-default text-uppercase edit">chỉnh sửa</a>
            </div>
        </div>

    </div>
</div>
<div class="modal fade" id="modal_show" tabindex="-1" role="dialog" aria-labelledby="myModalLabel"
     aria-hidden="true">
    <div class="modal-dialog modal-notify modal-warning" role="document">
        <!--Content-->
        <div class="modal-content">
            <!--Header-->
            <div class="modal-header">
                <p class="heading lead text-uppercase">thêm </p>

                <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                    <span aria-hidden="true" class="white-text">&times;</span>
                </button>
            </div>

            <!--Body-->
            <div class="modal-body">
                <form id="form">
                    <table class="table table-hover border">
                        <thead>

                        </thead>
                        <tbody>


                        <tr>
                            <th>total</th>
                            <td><input id="total" type="number" data-value-type="number" name="total"
                                       class="form-control">
                                <label for="total"></label></td>
                        </tr>
                        <tr>
                            <th>img</th>
                            <td><input id="img" type="file" name="img" class="form-control">
                                <label for="img"></label></td>
                        </tr>


                        </tbody>
                    </table>
                    <div class="modal-footer justify-content-center">
                        <button type="submit"  class="btn btn-warning text-uppercase  ">tạo</button>
                        <a type="button" class="btn btn-outline-warning waves-effect text-uppercase  "
                           data-dismiss="modal">Hủy</a>
                    </div>
                </form>
            </div>

            <!--Footer-->

        </div>
        <!--/.Content-->
    </div>
</div>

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

                    <a href="" class="white-text mx-3">DANH SÁCH
                        HÌNH ẢNH
                        MÀU <%=(phoneColors != null && !phoneColors.isEmpty()) ? (phoneColors.get(0)._phoneColor()._phone().getName() + " " + phoneColors.get(0)._phoneColor()._color().getName()) : ""%>
                    </a>

                    <div>
                        <button type="button" class="btn btn-outline-white btn-rounded btn-sm px-2">
                            <i class="fa-solid fa-rotate-left"></i>
                        </button>
                        <button id="btn_show" type="button"
                                class="btn btn-outline-white btn-rounded btn-sm px-2">
                            <i class="fa-solid fa-plus"></i>
                        </button>
                        <button type="button" class="btn btn-outline-white btn-rounded btn-sm px-2">
                            <i class="fa-solid fa-file-arrow-down"></i>
                        </button>
                    </div>

                </div>
                <!--/Card image-->

                <!-- Modal: modalCart -->
                <!-- Modal: modalCart -->
                <!--Modal: modalConfirmDelete-->
                <!--Modal: modalConfirmDelete-->
                <div class="px-4">

                    <div class="table-wrapper">
                        <!--Table-->
                        <table id="detail" class="table border table-hover mb-0">

                            <!--Table head-->
                            <thead>
                            <tr>
                                <th>
                                    <input class="form-check-input" type="checkbox" id="checkbox">
                                    <label class="form-check-label" for="checkbox" class="mr-2 label-table"></label>
                                </th>
                                <th class="th-sm">
                                    #
                                </th>
                                <th class="th-sm">
                                    img
                                </th>
                                <th class="th-lg">
                                    name
                                </th>
                                <th class="th-lg">
                                    date
                                </th>
                                <th class="th-lg">
                                    Action
                                </th>
                            </tr>
                            </thead>
                            <!--Table head-->

                            <!--Table body-->
                            <tbody>

                            <%
                                if (phoneColors != null && !phoneColors.isEmpty()) {
                                    for (int i = 0; i < phoneColors.size(); i++) {

                            %>

                            <tr>
                                <th scope="row">
                                    <input class="form-check-input" type="checkbox"
                                           id="checkbox-<%=phoneColors.get(i).getId()%>">
                                    <label class="form-check-label" for="checkbox-<%=phoneColors.get(i).getId()%>"
                                           class="label-table"></label>
                                </th>
                                <td><%=i%>
                                </td>
                                <td><img src="<%=phoneColors.get(i).getLink()%>" alt="" width="50px" height="50px">
                                </td>
                                <td><%=phoneColors.get(i).getName()%>
                                </td>
                                <td>
                                    <%=phoneColors.get(i).getCreated_at()%>
                                    </br>
                                    <%=phoneColors.get(i).getUpdated_at()%>
                                </td>

                                <td>
                                    <a href="/admin/manage/phone/phonecolor/image/edit?id=<%=phoneColors.get(i).getId()%>"><i
                                            class="far fa-edit"></i></a>
                                    <a><i val="<%=phoneColors.get(i).getId()%>"
                                          class="far fa-trash-alt"></i></a>
                                </td>

                            </tr>
                            <%
                                    }
                                }
                            %>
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
<content tag="local_script">
    <script src="/js/admin/form.js"></script>
    <script>
        $(document).ready(function () {

            $('form#form').submit(function (event) {
                event.preventDefault();
                var form = $(this);
                var j = {};
                j = form.serializeJSON();
                j['phone_colorId'] = <%=id%>
                    add(j, "/api/phone-color");
            });

            $(' tbody').on('click', 'i.fa-trash-alt', function () {
                data = {

                    phoneId: $(this).attr('val'),
                    colorId: $(this).attr('val2')
                }
                dele(data, "/api/phone-color");
            });
            $('#delete').on('click', function () {
                data = {

                    phoneId: $(this).attr('val'),
                    colorId: $(this).attr('val2')
                }
                dele(data, "/api/phone-color");
            })


            $(' tbody').on('click', 'i.fa-eye', function () {
                view($(this).attr('val'), $(this).attr('val2'));
            });


            function view(phoneId, colorId) {
                $.ajax({
                    type: 'GET', url: "/api/phone-color" + "?phoneId=" + phoneId + "&colorId=" + colorId
                }).done(function (responseText) {
                    $('#viewDetail').modal();
                    $('#viewDetail .detail-phoneId').text(responseText.phoneId);
                    $('#viewDetail .detail-colorId').text(responseText.colorId);
                    $('#viewDetail .detail-img').text(responseText.img);
                    $('#viewDetail .detail-total').text(responseText.total);
                    $('#viewDetail .detail-created').text(responseText.created_at);
                    $('#viewDetail .detail-updated').text(responseText.updated_at);
                    $('#viewDetail #edit').attr('href', '/admin/manage/phonecolor/edit?phoneId=' + responseText.phoneId + '&colorId=' + responseText.colorId);
                    $('#viewDetail #delete').attr('val', responseText.phoneId);
                    $('#viewDetail #delete').attr('val2', responseText.colorId);
                }).fail(function (jqXHR, status, error) {
                    if (jqXHR.status !== 500) {
                        warningAlert('Lỗi liệu lỗi');
                    } else warningAlert("Xảy ra lỗi. <br/>Vui lòng liên hệ Admin.");
                })
            }

            $('.mdb-select').materialSelect({});
            $('table#detail').DataTable({
                "scrollY": "100vh",
                "scrollCollapse": true,
                "paging": true,
                "pagingType": "full_numbers"
            });
            $('.dataTables_length').addClass('bs-select');
            // SideNav Initialization

        })
    </script>
</content>
</body>

</html>

<%@ page import="vn.edu.hcmuaf.fit.api.phoneColor.PhoneColor" %>
<%@ page import="vn.edu.hcmuaf.fit.api.phones.Phone" %>
<%@ page import="java.util.List" %>
<%@ page import="vn.edu.hcmuaf.fit.api.promots.Promot" %>
<%@ page import="vn.edu.hcmuaf.fit.api.phonePromot.PhonePromot" %>
<%@ page import="vn.edu.hcmuaf.fit.api.phonePromot.PhonePromotDAO" %>
<%@ page import="vn.edu.hcmuaf.fit.api.phones.PhoneDAO" %>
<%@ page import="java.util.Map" %>
<%@ page import="java.util.HashMap" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="vn.edu.hcmuaf.fit.api.promots.PromotDAO" %>
<%@ page import="vn.edu.hcmuaf.fit.api.phoneEndow.PhoneEndowDAO" %>
<%@ page import="vn.edu.hcmuaf.fit.api.phoneEndow.PhoneEndow" %>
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

<%
    String id = request.getParameter("id");
    Map<String, List<Object>> map = new HashMap<>();
    List<Object> obs = new ArrayList<>(PhoneEndowDAO.getInstance().listValue(" endowId ", " and phoneId=" + id, Integer.class));
    String sql = "";
    if (!obs.isEmpty()) {
        map.put("id", obs);
        sql = " and id not in (<id>)";
    }
    List<PhoneEndow> phonePromots =   PhoneEndowDAO.getInstance().list(" and phoneId =" + id, PhoneEndow.class, null, null, null, null);
    Phone phone =   PhoneDAO.getInstance()
            .get(" and id=" + id, Phone.class, null).get();
    List<Endow> promots =   EndowDAO.getInstance().list(sql, Endow.class, null, null, map, null);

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
                        <th>promotId</th>
                        <td class="font-weight-normal align-left-10 detail-promotId"></td>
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

                        <th>end at</th>
                        <td class="font-weight-normal align-left-10 detail-end"></td>
                    </tr>
                    <tr>
                        <th> start at</th>
                        <td class="font-weight-normal align-left-10 detail-start"></td>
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
                            <th>start</th>
                            <td><input
                                    id="start"
                                    type="datetime-local"
                                    name="start_at"
                            /></td>
                        </tr>
                        <tr>
                            <th>end</th>
                            <td><input
                                    id="end"
                                    type="datetime-local"
                                    name="end_at"
                            /></td>
                        </tr>

                        <tr>
                            <th>endowID</th>
                            <td>
                                <select data-value-type="number" searchable="Search and add here..."
                                        class="mdb-select md-form" name="promotId">
                                    <%
                                        for (Endow pc : promots
                                        ) {
                                    %>
                                    <option value="<%=pc.getId()%>"><%=pc.getName()%>
                                    </option>
                                    <%
                                        }
                                    %>
                                </select>
                            </td>
                        </tr>

                        </tbody>
                    </table>
                    <div class="modal-footer justify-content-center">
                        <button type="submit" class="btn btn-warning text-uppercase  ">tạo</button>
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

                    <a href="" class="white-text mx-3">DANH SÁCH KHUYẾN MÃI <%=phone.getName()%>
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
                <div class="px-4">

                    <div class="table-wrapper">
                        <!--Table-->
                        <table id="detail" class="table table-hover border mb-0">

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
                                    name
                                </th>
                                <th class="th-lg">
                                    Start-at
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
                                for (int i = 0; i < phonePromots.size(); i++) {

                            %>
                            <tr>
                                <th scope="row">
                                    <input class="form-check-input" type="checkbox" id="checkbox1">
                                    <label class="form-check-label" for="checkbox1" class="label-table"></label>
                                </th>
                                <td><%=i%>
                                </td>
                                <td><%=phonePromots.get(i)._endow().getName()%>
                                </td>
                                <td><%=phonePromots.get(i)._endow().getStart_at()%>
                                    </br>
                                    <%=phonePromots.get(i)._endow().getEnd_at()%>
                                </td>
                                <td><%=phonePromots.get(i).getCreated_at()%>
                                    </br>
                                    <%=phonePromots.get(i).getUpdated_at()%>
                                </td>

                                <td>
                                    <a href="/admin/manage/phone/phoneendow/edit?phoneId=<%=phonePromots.get(i).getPhoneId()%>&promotId=<%=phonePromots.get(i).getEndowId()%>"><i
                                            class="far fa-edit"></i></a>

                                    <a><i val="<%=phonePromots.get(i).getPhoneId()%>"
                                          val2="<%=phonePromots.get(i).getEndowId()%>"
                                          class="far fa-trash-alt"></i></a>
                                </td>

                            </tr>
                            <%}%>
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
    <script src="/src/js/admin/form.js"></script>
    <script>
        $(document).ready(function () {
            $('.mdb-select').materialSelect({});
            $('form#form').submit(function (event) {
                event.preventDefault();
                var form = $(this);
                var j = {};
                j = form.serializeJSON();
                j['phoneId'] = <%=phone.getId()%>
                    add(j, "/api/phone-promot");
            });

            $(' tbody').on('click', 'i.fa-trash-alt', function () {
                data = {

                    phoneId: $(this).attr('val'),
                    promotId: $(this).attr('val2')
                }
                dele(data, "/api/phone-promot");
            });
            $('#delete').on('click', function () {
                data = {

                    phoneId: $(this).attr('val'),
                    promotId: $(this).attr('val2')
                }
                dele(data, "/api/phone-promot");
            })


            $(' tbody').on('click', 'i.fa-eye', function () {
                view($(this).attr('val'), $(this).attr('val2'));
            });


            function view(phoneId, promotId) {
                $.ajax({
                    type: 'GET', url: "/api/phone-promot" + "?phoneId=" + phoneId + "&promotId=" + promotId
                }).done(function (responseText) {
                    $('#viewDetail').modal();
                    $('#viewDetail .detail-phoneId').text(responseText.phoneId);
                    $('#viewDetail .detail-promotId').text(responseText.promotId);
                    $('#viewDetail .detail-end').text(responseText.end_at);
                    $('#viewDetail .detail-start').text(responseText.start_at);
                    $('#viewDetail .detail-created').text(responseText.created_at);
                    $('#viewDetail .detail-updated').text(responseText.updated_at);
                    $('#viewDetail #edit').attr('href', '/admin/manage/phonepromot/edit?phoneId=' + responseText.phoneId + '&promotId=' + responseText.promotId);
                    $('#viewDetail #delete').attr('val', responseText.phoneId);
                    $('#viewDetail #delete').attr('val2', responseText.promotId);
                }).fail(function (jqXHR, status, error) {
                    if (jqXHR.status !== 500) {
                        warningAlert('Lỗi liệu lỗi');
                    } else warningAlert("Xảy ra lỗi. <br/>Vui lòng liên hệ Admin.");
                })
            }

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

<%@ page import="java.util.List" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.caps.Cap" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.phones.Phone" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.phoneCap.PhoneCap" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.phoneCap.PhoneCapDAO" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.phones.PhoneDAO" %>
<%@ page import="java.util.Map" %>
<%@ page import="java.util.HashMap" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.caps.CapDAO" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.agency.AgencyDAO" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.agency.Agency" %>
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
    Phone phone = new PhoneDAO().get(" and id=" + id, Phone.class, null).get();

    Map<String, List<Object>> map = new HashMap<>();
    List<Object> obs = new ArrayList<>(new PhoneCapDAO().listValue(" capId ", " and phoneId=" + id, Integer.class));
    String sql = "";
    if (!obs.isEmpty()) {
        map.put("id", obs);
        sql = " and id not in (<id>)";
    }

    Map<String, List<Object>> map2 = new HashMap<>();
    List<Object> obs2 = new ArrayList<>(new PhoneCapDAO().listValue(" capId ", " and phoneId=" + id, Integer.class));
    String sql2 = "";
    if (!obs2.isEmpty()) {
        map2.put("id", obs);
        sql2 = " and id not in (<id>)";
    }
    List<PhoneCap> phoneCaps = new PhoneCapDAO().list(" and phoneId =" + id, PhoneCap.class, null, null, null, null);
    List<Cap> caps = new CapDAO().list(sql, Cap.class, null, null, map, null);
    List<Phone> phones = new PhoneDAO().list(sql2, Phone.class, null, null, map2, null);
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
                        <th>capId</th>
                        <td class="font-weight-normal align-left-10 detail-capId"></td>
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
                            <th>capId</th>
                            <td>
                                <select data-value-type="number" searchable="Search and add here..."
                                        class="mdb-select md-form" name="capId">
                                    <%
                                        for (int i = 0; i < caps.size(); i++) {
                                            Cap pc = caps.get(i);
                                    %>
                                    <option <%=i == 0 ? "selected" : ""%> value="<%=pc.getId()%>"><%=pc.getName()%>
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

                    <a href="" class="white-text mx-3">DANH SÁCH BỘ NHỚ <%=phone.getName()%>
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
                                    cap
                                </th>
                                <th class="th-lg">
                                    price
                                </th>
                                <th class="th-lg">
                                    sl
                                </th>
                                <th class="th-lg">
                                    status
                                </th>
                                <th class="th-lg">
                                    agency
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
                            <tr>
                                <%
                                    for (int i = 0; i < phoneCaps.size(); i++) {

                                %>
                                <th scope="row">
                                    <input class="form-check-input" type="checkbox" id="checkbox1">
                                    <label class="form-check-label" for="checkbox1" class="label-table"></label>
                                </th>
                                <td><%=i%>
                                </td>
                                <td><%=phoneCaps.get(i).buildName()%>
                                </td>
                                <td><%=phoneCaps.get(i).getPriceOr() != null ? phoneCaps.get(i).getPriceOr() : ""%>
                                    </br>
                                    <%=phoneCaps.get(i).getPriceSale() != null ? phoneCaps.get(i).getPriceSale() : ""%>
                                </td>
                                <td>
                                    <%=phoneCaps.get(i).getQuantity() != null ? phoneCaps.get(i).getQuantity() : ""%>
                                </td>
                                <td>
                                    <%=phoneCaps.get(i).getStatus() != null ? phoneCaps.get(i).getStatus() : ""%>
                                </td>
                                <td>
                                    <%=  phoneCaps.get(i).getAgencyId() != null ? phoneCaps.get(i)._agency().getName() : ""%>
                                </td>
                                <td>
                                    <%=phoneCaps.get(i).getCreated_at()%>
                                    </br>
                                    <%=phoneCaps.get(i).getUpdated_at()%>
                                </td>
                                <td>
                                    <a href="/admin/manage/phone/phonecap/edit?phoneId=<%=phoneCaps.get(i).getPhoneId()%>&capId=<%=phoneCaps.get(i).getCapId()%>"><i
                                            class="far fa-edit"></i></a>
                                    <a><i val="<%=phoneCaps.get(i).getPhoneId()%>"
                                          val2="<%=phoneCaps.get(i).getCapId()%>"
                                          class="far fa-trash-alt"></i></a>

                                    <%if (phoneCaps.get(i).getStatus().equalsIgnoreCase("đã hết hàng")) {%>
                                    <a> <i val="<%=phoneCaps.get(i).getId()%>" class="fa-solid fa-xmark"></i> </a>
                                    <%}%>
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
    <script src="/js/admin/form.js"></script>
    <script>
        $(document).ready(function () {
            $('.mdb-select').materialSelect({});
            $('form#form').submit(function (event) {
                event.preventDefault();
                var form = $(this);
                var j = {};
                j = form.serializeJSON();
                j['phoneId'] = <%=phone.getId()%>;
                add(j, "/api/phone-cap");
            });
            $(' tbody').on('click', 'i.fa-trash-alt', function () {
                data = {

                    phoneId: $(this).attr('val'),
                    capId: $(this).attr('val2')
                }
                dele(data, "/api/phone-cap");
            });

            $(' tbody').on('click', 'i.fa-xmark', function () {
                let data2 = {
                    id: $(this).attr('val')
                }
                Swal.fire({
                    title: 'Are you sure?',
                    text: "You won't be able to revert this!",
                    icon: 'warning',
                    showCancelButton: true,
                    confirmButtonColor: '#3085d6',
                    cancelButtonColor: '#d33',
                    confirmButtonText: 'Yes, update it!'
                }).then((result) => {
                    if (result.value === true) {
                        $.ajax({
                            type: 'PUT', url: "/api/phone-cap2",
                            dataType: 'json',
                            contentType: 'application/json',
                            data: JSON.stringify(data2),

                        }).done(function (responseText) {
                            Swal.fire({
                                title: ' add success',
                                icon: 'success',
                                confirmButtonColor: '#3085d6',
                                cancelButtonColor: '#d33',
                                confirmButtonText: 'OK',
                                allowOutsideClick: false,
                                allowEscapeKey: false,
                                allowEnterKey: false
                            }).then((result) => {
                                if (result.isConfirmed) {
                                    window.location.reload()
                                }
                            })

                        }).fail(function (jqXHR, status, error) {
                            if (jqXHR.status !== 500) {
                                warningAlert(jqXHR.responseText);
                            } else warningAlert("Xảy ra lỗi. <br/>Vui lòng liên hệ Admin để sửa lỗi.");
                        })

                    }
                })
            });
            $('#delete').on('click', function () {
                data = {

                    phoneId: $(this).attr('val'),
                    capId: $(this).attr('val2')
                }
                dele(data, "/api/phone-cap");
            })


            $(' tbody').on('click', 'i.fa-eye', function () {
                view($(this).attr('val'), $(this).attr('val2'));
            });


            function view(phoneId, capId) {
                $.ajax({
                    type: 'GET', url: "/api/phone-cap" + "?phoneId=" + phoneId + "&capId=" + capId
                }).done(function (responseText) {
                    $('#viewDetail').modal();
                    $('#viewDetail .detail-phoneId').text(responseText.phoneId);
                    $('#viewDetail .detail-capId').text(responseText.capId);
                    $('#viewDetail .detail-created').text(responseText.created_at);
                    $('#viewDetail .detail-updated').text(responseText.updated_at);
                    $('#viewDetail #edit').attr('href', '/admin/manage/phonecap/edit?phoneId=' + responseText.phoneId + '&capId=' + responseText.capId);
                    $('#viewDetail #delete').attr('val', responseText.phoneId);
                    $('#viewDetail #delete').attr('val2', responseText.capId);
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

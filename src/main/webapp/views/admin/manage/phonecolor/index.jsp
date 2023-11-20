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


    Map<String, List<Object>> map = new HashMap<>();
    List<Object> obs = new ArrayList<>(PhoneColorDAO.getInstance().listValue(" colorId ", " and phoneId=" + id, Integer.class));

    List<PhoneColor> phoneColors = PhoneColorDAO.getInstance().list(" and phoneId =" + id, PhoneColor.class, null, null, null, null);
    String sql = "";
    if (!obs.isEmpty()) {
        map.put("id", obs);
        sql = " and id not in (<id>)";
    }
    Phone phone = PhoneDAO.getInstance()
            .get(" and id=" + id, Phone.class, null).get();
    List<Color> colors = ColorDAO.getInstance().list(sql, Color.class, null, null, map, null);


%>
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
                        <input value="<%=phone.getId()%>" type="hidden" name="phoneId"/>

                        <tr>
                            <th>img</th>
                            <td>

                                <img width="50" height="50" id="image" src=""
                                     class="w-full h-full align-middle"/>

                                <input name="thumbnail" type="file" multiple required
                                       id="image-upload" accept=".png, .jpg, .jpeg"
                                />
                            </td>
                        </tr>

                        <tr>
                            <th>colorId</th>
                            <td>
                                <select name="colorId" data-value-type="number" searchable="Search and add here..."
                                        class="mdb-select md-form">
                                    <%
                                        for (Color pc : colors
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

                    <a href="" class="white-text mx-3">DANH SÁCH MÀU <%=phone.getName()%>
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
                                    update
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
                                for (int i = 0; i < phoneColors.size(); i++) {

                            %>

                            <tr>
                                <th scope="row">
                                    <input class="form-check-input" type="checkbox"
                                           id="checkbox-<%=phoneColors.get(i).getPhoneId()%>">
                                    <label class="form-check-label" for="checkbox-<%=phoneColors.get(i).getPhoneId()%>"
                                           class="label-table"></label>
                                </th>
                                <td><%=i%>
                                </td>
                                <td>

                                    <a data-caption="<%=phoneColors.get(i)._color().getName()%>" data-fancybox="gallery"
                                       data-src="<%=phoneColors.get(i).getImage()%>">
                                        <img src="<%=phoneColors.get(i).getImage()%>" alt="" width="50px" height="50px">
                                    </a>
                                </td>
                                <td><%=phoneColors.get(i)._color().getName()%>
                                </td>
                                <td>
                                    <%=phoneColors.get(i).getCreated_at()%>
                                    </br>
                                    <%=phoneColors.get(i).getUpdated_at()%>
                                </td>

                                <td>
                                    <a href="/admin/manage/phone/phonecolor/edit?phoneId=<%=phoneColors.get(i).getPhoneId()%>&colorId=<%=phoneColors.get(i).getColorId()%>"><i
                                            class="far fa-edit"></i></a>
                                    <a><i val="<%=phoneColors.get(i).getPhoneId()%>"
                                          val2="<%=phoneColors.get(i).getColorId()%>"
                                          class="far fa-trash-alt"></i></a>
                                    <a href="/admin/manage/phone/phonecolor/image?id=<%=phoneColors.get(i).getId()%>">
                                        <i class="fa-solid fa-up-right-from-square mr-1">
                                        </i>
                                    </a>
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

            $('form#form').on('submit', function (event) {
                event.preventDefault();
                console.log($(this)[0])
                var formData = new FormData($(this)[0]);
                for (var pair of formData.entries()) {
                    console.log(pair[0] + ": " + pair[1]);
                }

                addFile(formData, "/api/phone-color");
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


            $('.mdb-select').materialSelect({});
            $('table#detail').DataTable({
                "scrollY": "100vh",
                "scrollCollapse": true,
                "paging": true,
                "pagingType": "full_numbers"
            });
            $('.dataTables_length').addClass('bs-select');
            // SideNav Initialization
            var file;
            $("#image-upload").on('change', function (e) {
                if (file) {
                    URL.revokeObjectURL(file.preview);
                }
                file = e.target.files[0];
                file.preview = URL.createObjectURL(file);
                $("#image").attr("src", file.preview);
            })
        })
    </script>
</content>
</body>

</html>

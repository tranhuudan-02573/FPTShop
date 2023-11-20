<%@ page import="java.util.List" %>
<%@ page import="vn.edu.hcmuaf.fit.api.images.Image" %>
<%@ page import="vn.edu.hcmuaf.fit.api.phones.Phone" %>
<%@ page import="vn.edu.hcmuaf.fit.api.images.ImageDAO" %>
<%@ page import="vn.edu.hcmuaf.fit.api.phones.PhoneDAO" %>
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
    List<Image> iamges =   ImageDAO.getInstance().list(" and phoneId =" + id, Image.class, null, null, null, null);
    Phone phone =   PhoneDAO.getInstance()
            .get(" and id=" + id, Phone.class, null).get();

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
                        <th>id</th>
                        <td class="font-weight-normal align-left-10 detail-id"></td>
                    </tr>
                    <tr>
                        <th>link</th>
                        <td class="font-weight-normal align-left-10 ">

                            <img width="50" height="50" src="" class="detail-link">
                        </td>
                    </tr>
                    <tr>
                        <th>desc</th>
                        <td class="font-weight-normal align-left-10 detail-desc"></td>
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
                <button type="button" class="btn btn-outline-default text-uppercase" id="delete" val="">
                    xoa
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
                <form id="form-add" enctype="multipart/form-data">
                    <table class="table table-hover border">
                        <thead>

                        </thead>
                        <tbody>

                        <input value="<%=phone.getId()%>" type="hidden" name="phoneId"/>

                        <tr>
                            <th>link</th>
                            <td>

                                <img width="50" height="50" id="image" src=""
                                     class="w-full h-full align-middle"/>

                                <input name="thumbnail" type="file" multiple required
                                       id="image-upload" accept=".png, .jpg, .jpeg"
                                />
                            </td>
                        </tr>
                        <tr>
                            <th>
                                <label data-error="error" data-success="right" for="input-char-counter1"> name</label>
                            </th>
                            <td>
                                <div class="md-form m-0">
                                    <input id="input-char-counter1" type="text" name="name"
                                           required
                                           class="form-control validate m-0 ">
                                </div>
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

                    <a href="" class="white-text mx-3">DANH SÁCH hình ảnh <%=phone.getName()%>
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
                                    name
                                </th>
                                <th class="th-lg">
                                    link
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
                                for (int i = 0; i < iamges.size(); i++) {

                            %>

                            <tr>
                                <th scope="row">
                                    <input class="form-check-input" type="checkbox"
                                           id="checkbox-<%=iamges.get(i).getId()%>">
                                    <label class="form-check-label" for="checkbox-<%=iamges.get(i).getId()%>"
                                           class="label-table"></label>
                                </th>
                                <td><%=i%>
                                </td>
                                <td><%=iamges.get(i).getName()%>
                                </td>
                                <td>
                                    <a data-caption="<%=iamges.get(i).getName()%>" data-fancybox="gallery"
                                       data-src="<%=iamges.get(i).getLink()%>">
                                        <img width="50" height="50" src="<%=iamges.get(i).getLink()%>">
                                    </a>
                                </td>
                                <td>
                                    <%=iamges.get(i).getCreated_at()%>
                                    </br>
                                    <%=iamges.get(i).getUpdated_at()%>
                                </td>
                                <td>
                                    <a href="/admin/manage/phone/phoneimage/edit?id=<%=iamges.get(i).getId()%>"><i
                                            class="far fa-edit"></i></a>

                                    <a><i val="<%=iamges.get(i).getId()%>"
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
    <script src="/js/admin/form.js"></script>
    <script>

        $(document).ready(function () {

            $('form#form-add').submit(function (event) {
                event.preventDefault();
                var formData = new FormData($(this)[0]);
                for (var pair of formData.entries()) {
                    console.log(pair[0] + ": " + pair[1]);
                }

                addFile(formData, "/api/image");
            });

            $(' tbody').on('click', 'i.fa-trash-alt', function () {
                data = {

                    id: $(this).attr('val')
                }
                dele(data, "/api/image");
            });
            $('#delete').on('click', function () {
                data = {

                    id: $(this).attr('val')
                }
                dele(data, "/api/image");
            })


            $(' tbody').on('click', 'i.fa-eye', function () {
                view($(this).attr('val'));
            });


            function view(id) {
                $.ajax({
                    type: 'GET', url: "/api/image" + "?id=" + id
                }).done(function (responseText) {
                    $('#viewDetail').modal();
                    $('#viewDetail .detail-id').text(responseText.id);
                    $('#viewDetail .detail-link').attr('src', responseText.link);
                    $('#viewDetail .detail-desc').text(responseText.desc);
                    $('#viewDetail .detail-phoneId').text(responseText.phoneId);
                    $('#viewDetail .detail-created').text(responseText.created_at);
                    $('#viewDetail .detail-updated').text(responseText.updated_at);
                    $('#viewDetail #edit').attr('href', '/admin/manage/phoneimage/edit?id=' + responseText.id);
                    $('#viewDetail #delete').attr('val', responseText.id);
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

<%@ taglib prefix="ckeditor" uri="http://ckeditor.com" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.users.User" %>
<%@ page import="vn.edu.hcmuaf.fit.until.SessionUntil" %>
<%@ page import="vn.edu.hcmuaf.fit.constant.Variable" %>
<%@ page import="java.util.List" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.brands.Brand" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.caps.Cap" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.models.Model" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.phones.Phone" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.sales.Sale" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.phones.PhoneDAO" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.brands.BrandDAO" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.models.ModelDAO" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.caps.CapDAO" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.sales.SaleDAO" %>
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
    List<Brand> brands = new BrandDAO().list("", Brand.class, null, null, null, null);
    List<Model> models = new ModelDAO().list("", Model.class, null, null, null, null);
    List<Cap> caps = new CapDAO().list("", Cap.class, null, null, null, null);
    List<Sale> sales = new SaleDAO().list("", Sale.class, null, null, null, null);
    List<Promot> promots = new PromotDAO().list("", Promot.class, null, null, null, null);
    List<Endow> endows = new EndowDAO().list("", Endow.class, null, null, null, null);
    List<Color> colors = new ColorDAO().list("", Color.class, null, null, null, null);
    User user = (User) SessionUntil.get(request, Variable.Global.ADMIN.toString());

    String desc = (String) request.getAttribute("desc");
    String content = (String) request.getAttribute("content");
    String weight = (String) request.getAttribute("weight");
    String length = (String) request.getAttribute("length");
    String height = (String) request.getAttribute("height");
    String width = (String) request.getAttribute("width");
    String brandId = (String) request.getAttribute("brandId");
    String modelId = (String) request.getAttribute("modelId");
    String capId = (String) request.getAttribute("capId");
    String installment = (String) request.getAttribute("installment");
    String enable = (String) request.getAttribute("enable");
    String colorId = (String) request.getAttribute("colorId");
    String chip = (String) request.getAttribute("chip");
    String storage = (String) request.getAttribute("storage");
    String pin = (String) request.getAttribute("pin");
    String screen = (String) request.getAttribute("screen");
    String saleId = (String) request.getAttribute("saleId");
    String promotId = (String) request.getAttribute("promotId");
    String endowId = (String) request.getAttribute("endowId");
    String isnew = (String) request.getAttribute("isnew");
    List<String> errors2 = (List<String>) request.getAttribute("errors2");

%>

<!--Double navigation-->
<!--/.Double navigation-->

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
                    <a href="" class="white-text mx-3 text-uppercase ">Tạo điện thoại mới</a>
                    <div>
                        <button type="button" class="btn btn-outline-white btn-rounded btn-sm px-2">
                            <i class="fa-solid fa-rotate-left"></i>
                        </button>
                        <button type="button" class="btn btn-outline-white btn-rounded btn-sm px-2">
                            <i class="fa-solid fa-repeat"></i>
                        </button>
                        <button type="button"
                                class="btn btn-outline-white btn-rounded btn-sm px-2">
                            <i class="fa-regular fa-floppy-disk"></i>
                        </button>
                    </div>

                </div>
                <!--/Card image-->

                <div class="px-4">

                    <div class="table-wrapper">
                        <!--Table-->
                        <%

                            if (errors2 != null && !errors2.isEmpty()) { %>
                        <div class="alert alert-warning alert-dismissible fade show" role="alert">
                            <% for (String error : errors2) { %> <strong><%= error %>
                        </strong> <br> <% } %>
                            <button type="button" class="close" data-dismiss="alert" aria-label="Close">
                                <span aria-hidden="true">&times;</span>
                            </button>
                        </div>
                        <%
                            }

                        %>
                        <form id="form" method="POST" action="/admin/manage/phone/create"
                              enctype="multipart/form-data">
                            <table class="table table-hover border">
                                <thead>

                                </thead>
                                <tbody>
                                <tr>
                                    <th><label data-error="error" data-success="right" for="name">
                                        name</label>
                                    </th>
                                    <td>
                                        <div class="md-form m-0">
                                            <input name="name" id="name" type="text"
                                                   required
                                                   class="form-control validate m-0 ">
                                        </div>

                                </tr>
                                <tr>
                                    <th><label data-error="error" data-success="right" for="chip">
                                        chip</label>
                                    </th>
                                    <td>
                                        <div class="md-form m-0">
                                            <input name="chip" id="chip" type="text"
                                                   required value="<%= chip !=null?chip:"" %>"
                                                   class="form-control validate m-0 ">
                                        </div>

                                </tr>
                                <tr>
                                    <th><label data-error="error" data-success="right" for="screen">
                                        screen</label>
                                    </th>
                                    <td>
                                        <div class="md-form m-0">
                                            <input name="screen" id="screen" type="text"
                                                   required value="<%= screen !=null?screen:"" %>"
                                                   class="form-control validate m-0 ">
                                        </div>

                                </tr>

                                <tr>
                                    <th><label data-error="error" data-success="right" for="storage">
                                        storage</label>
                                    </th>
                                    <td>
                                        <div class="md-form m-0">
                                            <input name="storage" id="storage" type="text"
                                                   required value="<%=storage !=null ? storage :""%>"
                                                   class="form-control validate m-0 ">
                                        </div>

                                </tr>
                                <tr>
                                    <th><label data-error="error" data-success="right" for="pin">
                                        pin</label>
                                    </th>
                                    <td>
                                        <div class="md-form m-0">
                                            <input name="pin" id="pin" type="text"
                                                   required value="<%=pin !=null ? pin :""%>"
                                                   class="form-control validate m-0 ">
                                        </div>

                                </tr>

                                <tr>
                                    <th><label data-error="error" data-success="right" for="desc"> desc</label>
                                    </th>
                                    <td>
                                        <div class="md-form m-0">
                                            <input name="desc" id="desc" type="text"
                                                   required value="<%=desc !=null ? desc :""%>"
                                                   class="form-control validate m-0 ">
                                        </div>
                                    </td>
                                </tr>


                                <tr>
                                    <th><label data-error="error" data-success="right" for="editor"> content</label>
                                    </th>
                                    <td>
                                        <div class="hidden mb-6">
                                                                        <textarea name="content" rows="" cols=""
                                                                                  id="editor"
                                                                                  required
                                                                        >
                                                                            <%=content != null ? content : ""%>
                                                                        </textarea>
                                        </div>
                                    </td>
                                </tr>
                                <tr>
                                    <th><label data-error="error" data-success="right" for="weight"> weight</label>
                                    </th>
                                    <td>
                                        <div class="md-form m-0">
                                            <input name="weight" step="0.01" id="weight" min="0" type="number"
                                                   required value="<%=weight !=null ? weight :""%>"
                                                   class="form-control validate m-0 ">
                                        </div>
                                    </td>
                                </tr>
                                <tr>
                                    <th><label data-error="error" data-success="right" for="image-upload3"> link</label>
                                    </th>
                                    <td>

                                        <img width="50" height="50" id="link" src=""
                                             class="w-full h-full align-middle"/>

                                        <input name="image" type="file" multiple required
                                               id="image-upload3" accept=".png, .jpg, .jpeg"
                                        />
                                    </td>
                                </tr>
                                <tr>
                                    <th><label data-error="error" data-success="right" for="height"> height</label>
                                    </th>
                                    <td>
                                        <div class="md-form m-0">
                                            <input id="height" step="0.01" min="0" type="number" name="height"
                                                   required value="<%=height !=null ? height :""%>"
                                                   class="form-control validate m-0 ">
                                        </div>
                                    </td>
                                </tr>
                                <tr>
                                    <th><label data-error="error" data-success="right" for="weight"> length</label>
                                    </th>
                                    <td>
                                        <div class="md-form m-0">
                                            <input name="length" step="0.01" id="length" min="0" type="number"
                                                   required value="<%=length !=null ? length :""%>"
                                                   class="form-control validate m-0 ">
                                        </div>
                                    </td>
                                </tr>
                                <tr>
                                    <th><label data-error="error" data-success="right" for="width"> width</label>
                                    </th>
                                    <td>
                                        <div class="md-form m-0">
                                            <input name="width" step="0.01" id="width" min="0" type="number"
                                                   required value=" <%=width !=null ? width :""%>"
                                                   class="form-control validate m-0 ">
                                        </div>
                                    </td>
                                </tr>


                                <tr>
                                    <th>is new</th>
                                    <td>
                                        <div class="custom-control custom-switch">
                                            <input name="isnew" type="checkbox"
                                                   value="true" <%=isnew !=null ? "checked" :""%>
                                                   required
                                                   class="custom-control-input validate m-0" id="isnew">
                                            <label data-error="error" data-success="right" class="custom-control-label"
                                                   for="isnew"></label>
                                        </div>
                                    </td>
                                </tr>
                                <tr>
                                    <th>enable</th>
                                    <td>
                                        <div class="custom-control custom-switch">
                                            <input name="enable" type="checkbox" value="true"

                                                   class="custom-control-input validate m-0" id="enable">
                                            <label data-error="error" data-success="right" class="custom-control-label"
                                                   for="enable"></label>

                                        </div>
                                    </td>
                                </tr>
                                <tr>
                                    <th>installment</th>
                                    <td>
                                        <div class="custom-control custom-switch">
                                            <input name="installment" type="checkbox"
                                                   value="true"  <%=installment !=null ? "checked" :""%>
                                                   required
                                                   class="custom-control-input validate m-0" id="installment">
                                            <label data-error="error" data-success="right" class="custom-control-label"
                                                   for="installment"></label>
                                        </div>
                                    </td>
                                </tr>

                                <tr>
                                    <th>thumbnail</th>
                                    <td>
                                        <img width="50" height="50" id="image" src=""
                                             class="w-full h-full align-middle"/>

                                        <input name="thumbnail" type="file"
                                               id="image-upload" accept=".png, .jpg, .jpeg"
                                        />

                                    </td>
                                </tr>
                                <tr>
                                    <th>thumbnail color</th>
                                    <td>
                                        <img width="50" height="50" id="image2" src=""
                                             class="w-full h-full align-middle"/>

                                        <input name="thumbnail2" type="file"
                                               id="image-upload2" accept=".png, .jpg, .jpeg"
                                        />

                                    </td>
                                </tr>

                                <tr>
                                    <th>brandId</th>
                                    <td>
                                        <select data-value-type="number" class="mdb-select md-form" name="brandId">
                                            <%

                                                for (Brand pc : brands
                                                ) {
                                            %>
                                            <option   <%=brandId != null ? Integer.parseInt(brandId) == pc.getId() ? "selected" : "" : ""%>
                                                    value="<%=pc.getId()%>"><%=pc.getName()%>
                                            </option>
                                            <%
                                                }
                                            %>
                                        </select>
                                    </td>
                                </tr>
                                <tr>
                                    <th>model</th>
                                    <td>
                                        <select data-value-type="number" class="mdb-select md-form" name="modelId">
                                            <option
                                                    value="0">
                                                choose model
                                            </option>
                                            <%

                                                for (Model pc : models
                                                ) {
                                            %>
                                            <option  <%=modelId != null ? Integer.parseInt(modelId) == pc.getId() ? "selected" : "" : ""%>
                                                    value="<%=pc.getId()%>"><%=pc.getName()%>
                                            </option>
                                            <%
                                                }
                                            %>
                                        </select>
                                    </td>
                                </tr>
                                <tr>
                                    <th>cap</th>
                                    <td>
                                        <select data-value-type="number" class="mdb-select md-form" name="capId">
                                            <%

                                                for (Cap pc : caps
                                                ) {
                                            %>
                                            <option <%=capId != null ? Integer.parseInt(capId) == pc.getId() ? "selected" : "" : ""%>
                                                    value="<%=pc.getId()%>"><%=pc.getName() + " " + pc.getUnit()%>
                                            </option>
                                            <%
                                                }
                                            %>
                                        </select>
                                    </td>
                                </tr>
                                <tr>
                                    <th>color</th>
                                    <td>
                                        <select data-value-type="number" class="mdb-select md-form" name="colorId">
                                            <%

                                                for (Color pc : colors
                                                ) {
                                            %>
                                            <option <%=colorId != null ? Integer.parseInt(colorId) == pc.getId() ? "selected" : "" : ""%>
                                                    value="<%=pc.getId()%>"><%=pc.getName()%>
                                            </option>
                                            <%
                                                }
                                            %>
                                        </select>
                                    </td>
                                </tr>
                                <tr>
                                    <th>sale</th>
                                    <td>
                                        <select data-value-type="number" class="mdb-select md-form" name="saleId">
                                            <option
                                                    value="0">
                                                choose model
                                            </option>
                                            <%

                                                for (Sale pc : sales
                                                ) {
                                            %>
                                            <option <%=saleId != null ? Integer.parseInt(saleId) == pc.getId() ? "selected" : "" : ""%>
                                                    value="<%=pc.getId()%>"><%=pc.getName()%>
                                            </option>
                                            <%
                                                }
                                            %>
                                        </select>
                                    </td>
                                </tr>
                                <tr>
                                    <th>promot</th>
                                    <td>
                                        <select data-value-type="number" class="mdb-select md-form" name="promotId">
                                            <option
                                                    value="0">
                                                choose promot
                                            </option>
                                            <%

                                                for (Promot pc : promots
                                                ) {
                                            %>
                                            <option <%=promotId != null ? Integer.parseInt(promotId) == pc.getId() ? "selected" : "" : ""%>
                                                    value="<%=pc.getId()%>"><%=pc.getName()%>
                                            </option>
                                            <%
                                                }
                                            %>
                                        </select>
                                    </td>
                                </tr>
                                <tr>
                                    <th>endow</th>
                                    <td>
                                        <select data-value-type="number" class="mdb-select md-form" name="endowId">
                                            <option
                                                    value="0">
                                                choose endow
                                            </option>
                                            <%

                                                for (Endow pc : endows
                                                ) {
                                            %>
                                            <option <%=endowId != null ? Integer.parseInt(endowId) == pc.getId() ? "selected" : "" : ""%>
                                                    value="<%=pc.getId()%>"><%=pc.getName()%>
                                            </option>
                                            <%
                                                }
                                            %>
                                        </select>
                                    </td>
                                </tr>

                                </tbody>
                            </table>
                            <button type="submit">submit</button>
                        </form>
                        <!--Table-->
                    </div>

                </div>
            </div>
            <!-- Table with panel -->
        </div>

    </div>
</main>
<%@ page import="com.ckeditor.CKEditorConfig" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.colors.Color" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.colors.ColorDAO" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.promots.Promot" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.endows.Endow" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.promots.PromotDAO" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.endows.EndowDAO" %>
<%
    CKEditorConfig settings = new CKEditorConfig();
    settings.addConfigValue("filebrowserBrowseUrl", "/lib/ckfinder/ckfinder.html");
    settings.addConfigValue("filebrowserImageBrowseUrl", "/lib/ckfinder/ckfinder.html?type=Images");
    settings.addConfigValue("filebrowserFlashBrowseUrl", "/lib/ckfinder/ckfinder.html?type=Flash");
    settings.addConfigValue("filebrowserUploadUrl", "/lib/ckfinder/core/connector/java/connector.java?command=QuickUpload&type=Files");
    settings.addConfigValue("filebrowserImageUploadUrl", "/lib/ckfinder/core/connector/java/connector.java?command=QuickUpload&type=Images");
    settings.addConfigValue("filebrowserFlashUploadUrl", "/lib/ckfinder/core/connector/java/connector.java?command=QuickUpload&type=Flash");
%>

<ckeditor:replace replace="editor" basePath="/lib/ckeditor/" config="<%=settings %>"/>
<content tag="local_script">
    <script src="/lib/ckfinder/ckfinder.js"></script>
    <script src="/lib/ckeditor/ckeditor.js"></script>
    <script>
        // const ck = CKEDITOR.replace('editor');
        // CKFinder.setupFCKeditor(ck, '/lib/ckfinder/');

        $(document).ready(function () {
            $('.mdb-select').materialSelect();

            // SideNav Initialization
            $(".button-collapse").sideNav({
                slim: true
            });
            new WOW().init();

            $('#dtBasicExample').DataTable();
            $('.dataTables_length').addClass('bs-select');

            var file;
            $("#image-upload").on('change', function (e) {
                if (file) {
                    URL.revokeObjectURL(file.preview);
                }
                file = e.target.files[0];
                file.preview = URL.createObjectURL(file);
                $("#image").attr("src", file.preview);
            })
            var file2;
            $("#image-upload2").on('change', function (e) {
                if (file2) {
                    URL.revokeObjectURL(file2.preview);
                }
                file2 = e.target.files[0];
                file2.preview = URL.createObjectURL(file2);
                $("#image2").attr("src", file2.preview);
            })
            var file3;
            $("#image-upload3").on('change', function (e) {
                if (file3) {
                    URL.revokeObjectURL(file3.preview);
                }
                file3 = e.target.files[0];
                file3.preview = URL.createObjectURL(file3);
                $("#link").attr("src", file3.preview);
            })
        })
    </script>
</content>
</body>

</html>

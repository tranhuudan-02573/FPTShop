<%@ page import="vn.edu.hcmuaf.fit.api.phones.Phone" %>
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
<main class="mt-1">
    <%

        String id = request.getParameter("id");

        Phone phone =   PhoneDAO.getInstance()
                .get(" and id = " + id, Phone.class, null).get();


    %>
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

                    <a href="" class="white-text mx-3 text-uppercase ">chi tiết điện thoại <%=phone.getName()%>
                    </a>

                    <div>
                        <button type="button" class="btn btn-outline-white btn-rounded btn-sm px-2">
                            <i class="fa-solid fa-rotate-left"></i>
                        </button>
                        <button type="button" class="btn btn-outline-white btn-rounded btn-sm px-2">
                            <i class="fa-solid fa-repeat"></i>
                        </button>
                        <button type="button" class="btn btn-outline-white btn-rounded btn-sm px-2">
                            <i class="fa-regular fa-floppy-disk"></i>
                        </button>
                    </div>

                </div>
                <style>
                    .size-text {
                        font-size: 24px;
                        font-weight: bold;
                    }

                    .stars {
                        font-size: 16px;
                    }

                    .number-evaluate {
                        font-size: 14px;
                        position: absolute;
                        top: 50%;
                        right: 15px;
                        transform: translateY(-50%);
                    }

                </style>
                <!--/Card image-->
                <div class="d-flex justify-content-between">
                    <div class="px-4">
                        <a class="btn btn-link"
                           href="/admin/manage/phone/phonecolor?id=<%=phone.getId()%>">Color</a><br/>
                        <a class="btn btn-link" href="/admin/manage/phone/phonecap?id=<%=phone.getId()%>">Cap</a><br/>
                        <a class="btn btn-link"
                           href="/admin/manage/phone/phonepromot?id=<%=phone.getId()%>">Promot</a><br/>
                        <a class="btn btn-link"
                           href="/admin/manage/phone/phoneendow?id=<%=phone.getId()%>">Endow</a><br/>
                        <a class="btn btn-link" href="/admin/manage/phone/phonespec?id=<%=phone.getId()%>">Spec</a><br/>
                        <a class="btn btn-link"
                           href="/admin/manage/phone/phoneimage?id=<%=phone.getId()%>">Images</a><br/>
                        <a class="btn btn-link" href="/admin/manage/review?phoneId=<%=phone.getId()%>">Review</a>
                        <div class="">
                            <div class="card text-center border-0 rounded-0">
                                <div class="">
                                    <p class="card-text mb-0 size-text"><%=phone.getAvgstar()%>
                                    </p>
                                    <ul class="nav justify-content-center">
                                        <% for (int i = 1; i <= phone.getAvgstar(); i++) { %>
                                        <li class="nav-item">
                                            <i class="fas fa-star"></i>
                                        </li>
                                        <% }
                                            if (phone.getAvgstar() % 2 != 0 || phone.getAvgstar() % 2 != 1) { %>
                                        <li class="nav-item">
                                            <i class="fas fa-star-half-alt" style="color: #ff7500;"></i>
                                        </li>
                                        <% } %>
                                    </ul>
                                    <p class="card-text"><small class="text-muted"><%=phone.count()%> đánh giá và nhận
                                        xét</small></p>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class=" w-100 mx-auto">

                        <div class="">
                            <div class="card border-0 rounded-0">
                                <div class="card-body">
                                    <ul class="nav flex-column">
                                        <% for (int i = 5; i >= 1; i--) { %>
                                        <li class="nav-item mt-4 position-relative">
                                            <span class="font-text"><%=i%> sao</span>
                                            <div class="progress">
                                                <div class="progress-bar
                  <% if (i == 1) { %>bg-danger<% }
                  else if (i == 2) { %>bg-warning<% }
                  else if (i == 3) { %>bg-info<% }
                  else if (i == 4) { %>bg-primary<% }
                  else if (i == 5) { %>bg-success<% } %>"
                                                     style="width: <%=(int)(phone.avg(i)*100)%>%"
                                                     aria-valuenow="<%= (int)(phone.avg(i)*100)%>"
                                                     aria-valuemin="0" aria-valuemax="100"></div>
                                            </div>
                                            <span class="font-text"><%=phone.count(i)%></span>
                                        </li>
                                        <% } %>
                                    </ul>
                                </div>
                            </div>
                        </div>

                    </div>


                </div>
            </div>
            <!-- Table with panel -->
        </div>

    </div>
</main>
<content tag="local_script">
    <script>
        $(document).ready(function () {
            $('.mdb-select').materialSelect({});
            // SideNav Initialization
            $(".button-collapse").sideNav({
                slim: true
            });
            new WOW().init();

            $('#dtBasicExample').DataTable();
            $('.dataTables_length').addClass('bs-select');


        })
    </script>
</content>
</body>

</html>
<%@ page import="java.util.List" %>
<%@ page import="vn.edu.hcmuaf.fit.until.CookieUntil" %>
<%@ page import="vn.edu.hcmuaf.fit.until.SessionUntil" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@include file="/common/taglib.jsp" %>
<html>
<head>
    <title>Title</title>
    <!-- Font Awesome -->
    <link rel="stylesheet" type="text/css" href="<c:url value='/lib/mdb4/css/bootstrap.min.css'/>">
    <link rel="stylesheet" type="text/css" href="<c:url value='/css/custom.css'/>">
    <link rel="stylesheet" type="text/css" href="<c:url value='/lib/mdb4/css/mdb.min.css'/>">
    <link rel="stylesheet" type="text/css"
          href="<c:url value='/lib/fa6/fontawesome-free-6.2.0-web/css/fontawesome.min.css'/>">
    <link rel="stylesheet" type="text/css" href="<c:url value='/lib/fa6/fontawesome-free-6.2.0-web/css/all.css'/>">
</head>
<body>
<%
    List<String> errors = (List<String>) request.getAttribute("errors");
    String username = CookieUntil.get("username2", request);
    String password = CookieUntil.get("password2", request);
    String username2 = (String) request.getAttribute("username");
    String remem = (String) request.getAttribute("remem");

    String n = CookieUntil.get("failedAttempts2", request);
    if (n == null) n = "0";
%>


<main class="mt-1">
    <!-- Section: Design Block -->
    <section class="background-radial-gradient overflow-hidden">
        <style>
            .background-radial-gradient {
                background-color: hsl(218, 41%, 15%);
                background-image: radial-gradient(650px circle at 0% 0%,
                hsl(218, 41%, 35%) 15%,
                hsl(218, 41%, 30%) 35%,
                hsl(218, 41%, 20%) 75%,
                hsl(218, 41%, 19%) 80%,
                transparent 100%),
                radial-gradient(1250px circle at 100% 100%,
                        hsl(218, 41%, 45%) 15%,
                        hsl(218, 41%, 30%) 35%,
                        hsl(218, 41%, 20%) 75%,
                        hsl(218, 41%, 19%) 80%,
                        transparent 100%);
            }

            #radius-shape-1 {
                height: 220px;
                width: 220px;
                top: -60px;
                left: -130px;
                background: radial-gradient(#44006b, #ad1fff);
                overflow: hidden;
            }

            #radius-shape-2 {
                border-radius: 38% 62% 63% 37% / 70% 33% 67% 30%;
                bottom: -60px;
                right: -110px;
                width: 300px;
                height: 300px;
                background: radial-gradient(#44006b, #ad1fff);
                overflow: hidden;
            }

            .bg-glass {
                background-color: hsla(0, 0%, 100%, 0.9) !important;
                backdrop-filter: saturate(200%) blur(25px);
            }
        </style>

        <div class="container px-4 py-5 px-md-5 text-center text-lg-start my-5">
            <div class="row gx-lg-5 align-items-center mb-5">

                <div class="col-lg-6 mb-5 mb-lg-0" style="z-index: 10">
                    <h1 class="my-5 display-5 fw-bold ls-tight" style="color: hsl(218, 81%, 95%)">
                        The best offer <br/>
                        <span style="color: hsl(218, 81%, 75%)">for your business</span>
                    </h1>
                    <p class="mb-4 opacity-70" style="color: hsl(218, 81%, 85%)">
                        Sign in
                    </p>
                </div>
                <%
                    int nn = Integer.parseInt(n);
                    if (nn >= 5) {
                %>
                <div class="alert alert-danger alert-dismissible fade show" role="alert">
                    Bạn đã đăng nhập sai quá 5 lần. hãy trở lại sau <strong>15 phút.</strong>
                    <button type="button" class="close" data-dismiss="alert" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                </div>
                <%
                } else {
                %>
                <div class="col-lg-6 mb-5 mb-lg-0 position-relative">
                    <div id="radius-shape-1" class="position-absolute rounded-circle shadow-5-strong"></div>
                    <div id="radius-shape-2" class="position-absolute shadow-5-strong"></div>

                    <div class="card bg-glass">
                        <div class="card-body px-4 py-5 px-md-5">
                            <%

                                if (errors != null && !errors.isEmpty()) { %>
                            <div class="alert alert-warning alert-dismissible fade show" role="alert">
                                <% for (String error : errors) { %> <strong><%= error %>
                            </strong> <br> <% } %>
                                <button type="button" class="close" data-dismiss="alert" aria-label="Close">
                                    <span aria-hidden="true">&times;</span>
                                </button>
                            </div>
                            <%
                                }
                            %>

                            <form class="text-center" style="color: #757575;" action="/login/admin"
                                  method="post">

                                <div class="md-form mb-3">
                                    <i class="fas fa-envelope prefix grey-text text-danger"
                                       style="right: 0px !important;"></i>
                                    <input type="email"
                                           value="<%=(username!=null)?username:((username2!=null)?username2:"")%>"
                                           id="mail"
                                           required name="email" class="form-control validate">
                                    <label data-error="wrong" data-success="right" for="mail">E-mail</label>
                                </div>

                                <div class="md-form mb-4">
                                    <i class="fas fa-lock prefix grey-text text-danger"
                                       style="right: 0px !important;"></i>
                                    <input type="password" value="<%=password!=null?password:""%>" id="pass"
                                           name="pass"
                                           pattern="^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$"
                                           title="Password must be at least 8 characters long and contain at least one uppercase letter, one lowercase letter, one number, and one special character (@$!%*?&)"
                                           required class="form-control validate">
                                    <label data-error="wrong" data-success="right" for="pass">Password</label>

                                </div>
                                <div class="d-flex justify-content-between">
                                    <!-- Material checked -->
                                    <div class="form-check p-0">
                                        <input type="checkbox" class="form-check-input"
                                               name="remem" <%=remem!=null?remem:(username!=null&&password!=null)?"checked":""%>
                                               id="remem">
                                        <label class="form-check-label" for="remem">Remember me</label>
                                    </div>
                                    <a href="/forgot-pass/admin" class="text-danger">Forgot password?</a>
                                </div>
                                <button type="submit" class="btn btn-danger">
                                    Sign in
                                </button>
                            </form>
                        </div>
                    </div>
                </div>
                <%}%>
            </div>
        </div>
    </section>

</main>
<script type="text/javascript" src="<c:url value='/lib/mdb4/js/jquery.min.js'/>"></script>
<script src="<c:url value='/lib/mdb4/js/popper.min.js'/>"></script>
<script src="<c:url value='/lib/mdb4/js/mdb.min.js'/>"></script>
<script src="<c:url value='/lib/mdb4/js/bootstrap.min.js'/>"></script>
<script src="<c:url value='/lib/sweetAlert2/sweetalert2.js'/>"></script>
<script src="<c:url value='/lib/jquery.serializejson.js'/>"></script>
<script>
    const Toast = Swal.mixin({
        toast: true,
        position: 'top-end',
        showConfirmButton: false,
        timer: 7000,
        showCloseButton: true,
        timerProgressBar: true,
        didOpen: (toast) => {
            toast.addEventListener('mouseenter', Swal.stopTimer)
            toast.addEventListener('mouseleave', Swal.resumeTimer)
        }
    })

    <%if (SessionUntil.get(request, "message") != null) { %>


    Toast.fire({
        icon: '<%=SessionUntil.get(request, "type") %>',
        title: '<%=SessionUntil.get(request, "message") %>'
    })

    <%

            SessionUntil.delItem(request, "message");
        }

    %>
</script>
</body>
</html>

<%@ page import="vn.edu.hcmuaf.fit.until.TranportUntil" %>
<%@ page import="vn.edu.hcmuaf.fit.until.CookieUntil" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>
<%@ include file="/common/taglib.jsp" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>


    <%@include file="/common/admin/css.jsp" %>

    <dec:getProperty property="page.local_style"/>
    <style> .loading, .loader {
        position: fixed;
        top: 0;
        left: 0;
        right: 0;
        bottom: 0;
        background-color: rgba(0, 0, 0, 0.5);
        z-index: 9999;
        display: none;
    }

    .loading img, .loader img {
        position: absolute;
        top: 50%;
        left: 50%;
        transform: translate(-50%, -50%);
    }</style>

</head>
<body class="fixed-sn mdb-skin">
<div class="loading">
    <img src="../js/loading5.gif" alt="Loading...">
</div>

<div class="loader">
    <img src="../js/loading4.gif" alt="Loading...">
</div>
<%%>
<%@include file="/common/admin/header.jsp" %>

<div>
    <dec:body/>
</div>


<%@include file="/common/admin/js.jsp" %>
<% List<String> errors = (List<String>) request.getAttribute("errors");


    String requestURI = request.getRequestURI();
    String queryString = request.getQueryString();

    if (queryString != null) {
        requestURI += "?" + queryString;
    }
%>
<script type="text/javascript">

    $(window).on('load', function () {
        var d = $(location).attr('href');
        if (d.endsWith("#show") == true) $('#modal_show').modal();

        <% if (errors != null && !errors.isEmpty()) { %>
        window.history.replaceState("", "", "#show");
        $('#modal_show').modal();
        <% } %>
        login2();
    });

    function login2() {

        $('#modal_show').on('hide.bs.modal', function () {
            window.history.replaceState("", "", "<%=requestURI%>");
        });
        $("#btn_show").click(function () {
            window.history.replaceState("", "", "<%=requestURI%>#show");
            $('#modal_show').modal();
        });
    }

    $(document).ready(function () {


        // SideNav Initialization
        $(".button-collapse").sideNav();

        $('#tableData').DataTable();


    })

    function active() {
        var currentURL = window.location.pathname;
        var path = currentURL.replace("/edit", "")
            .replace("/phonespec", "")
            .replace("/phonecap", "")
            .replace("/phonecolor", "")
            .replace("/phoneimage", "")
            .replace("/phonepromot", "")
            .replace("/phoneendow", "");
        var aa = document.querySelectorAll(".waves-effect");

        aa.forEach(function (link) {
            if (path === link.getAttribute("href")) {
                link.classList.toggle("active", true);
                var parentElement = link.closest('.collapsible-body');

                if (parentElement) {
                    var parentElement2 = parentElement.closest('li');
                    var parentElement3 = parentElement2.querySelector(".collapsible-header");
                    parentElement.style.display = "block";
                    parentElement2.classList.toggle("active", true);
                    parentElement3.classList.toggle("active", true);
                }
            }

        })
    }

    active();


    var isLoading = false;

    $(window).on('beforeunload', function () {
        isLoading = true;
        // Hiển thị biểu tượng tải
        $('.loader').show();
    });


    $(document).ready(function () {
        // Ẩn biểu tượng tải sau khi trang web đã tải hoàn tất

        isLoading = false;
        $('.loader').fadeOut('slow')
    });

    $(window).on('unload', function () {
        if (isLoading) {
            $('.loader').fadeOut('slow')
        }
    });

    $(window).on('load', function () {
        // clearTimeout(loaderTimeout);

        isLoading = false;
        $('.loader').fadeOut('slow')

    });

    $(document).ready(function () {


        $(document).ajaxStart(function () {
            $("div.loading").show();
        }).ajaxStop(function () {
            $("div.loading").hide();
        });
    });

    function checkPasswordMatch() {
        var password = document.getElementById("password");
        var repassword = document.getElementById("repassword");

        if (password.value !== repassword.value) {
            repassword.setCustomValidity("Mật khẩu nhập lại không chính xác");
            return false;
        } else {
            repassword.setCustomValidity("");
            return true;
        }
    }

    const Toast = Swal.mixin({
        toast: true,
        position: 'top-end',
        showConfirmButton: false,
        // timer: 7000,
        timerProgressBar: true,
        showCloseButton: true,
        didOpen: (toast) => {
            toast.addEventListener('mouseenter', Swal.stopTimer)
            toast.addEventListener('mouseleave', Swal.resumeTimer)
        }
    })
    <%if (SessionUntil.get(request, "message") != null) { %>


    Toast.fire({
        icon: '<%=SessionUntil.get(request,"type") %>',
        title: '<%=SessionUntil.get(request,"message") %>'
    })

    <%

            SessionUntil.delItem(request, "message");
        }

    %>
</script>
<dec:getProperty property="page.local_script"/>
</body>
</html>
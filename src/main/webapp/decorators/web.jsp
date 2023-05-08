<%@ page import="vn.edu.hcmuaf.fit.until.SessionUntil" %>
<%@ page import="vn.edu.hcmuaf.fit.constant.Variable" %>
<%@ page import="java.util.Map" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.ArrayList" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@include file="/common/taglib.jsp" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
    <meta charset="UTF-8" content="">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><dec:title default="Trang chủ"/></title>
    <meta name="viewport"
          content="width=device-width, user-scalable=no, initial-scale=1.0, maximum-scale=1.0, minimum-scale=1.0">
    <%@include file="/common/web/css.jsp" %>
    <dec:getProperty property="page.local_style"/>
    <style>
        .vi-custom-class {
            text-transform: none;
            font-family: Arial Unicode MS, sans-serif;
            font-size: 16px;
            font-weight: normal;
        }


        .dropdown:hover .dropdown-menu {
            display: block;
            z-index: 999;
            width: 400%;
        }

        .dropdown-item:hover {
            background-color: #dc3545 !important;
        }

        .text-cart strong:hover {
            color: #dc3545 !important;
        }

        .loading, .loader {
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
        }

    </style>
</head>
<body>
<!-- header -->

<div class="loading">
    <img src="../js/loading.gif" alt="Loading...">
</div>

<div class="loader">
    <img src="../js/loading3.gif" alt="Loading...">
</div>
<%@include file="/common/web/header.jsp" %>

<div class="container">
    <%@include file="/common/web/breadcrumb.jsp" %>
</div>


<!-- header -->
<%
    if (SessionUntil.get(request, "error") != null) {
        Map<String, String> map = (Map<String, String>) SessionUntil.get(request, "error");
        List<String> errors = new ArrayList<>(map.keySet());

%>
<div class="alert alert-warning alert-dismissible fade show" role="alert">
    <%
        for (String s : errors
        ) {

    %>
    <strong><%=s%>
    </strong> <%=map.get(s)%>
    </br>
    <%}%>
    <button type="button" class="close" data-dismiss="alert" aria-label="Close">
        <span aria-hidden="true">&times;</span>
    </button>
</div>
<%
        SessionUntil.delItem(request, "error");
    }%>
<dec:body/>

<!-- footer -->
<%@ include file="/common/web/footer.jsp" %>
<!-- footer -->
<%@include file="/common/web/js.jsp" %>

<dec:getProperty property="page.local_script"/>

<script type="text/javascript">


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
    $(function () {
    $('.material-tooltip-main').tooltip({
        template: '<div class="tooltip md-tooltip"><div class="tooltip-arrow md-arrow"></div><div class="tooltip-inner md-inner"></div></div>'
    });
    })
    $(function () {
        $('.material-tooltip-email').tooltip({
            template: '<div class="tooltip md-tooltip-email"><div class="tooltip-arrow md-arrow"></div><div class="tooltip-inner md-inner-email"></div></div>'
        });
    })

    $(document).ready(function () {


        $(document).ajaxStart(function () {
            $("div.loading").show();
        }).ajaxStop(function () {
            $("div.loading").hide();
        });
    });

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
        icon: '<%=SessionUntil.get(request,"type") %>',
        title: '<%=SessionUntil.get(request,"message") %>'
    })

    <%

            SessionUntil.delItem(request, "message");
        }

    %>


    $(document).ready(function () {

        $('#lsdh').click(function () {
            // when the user is not logged in, pop up the login popup and then when logged in, pass the url to /user-profile#panel22 check with a session variable

            $.ajax({
                url: "UserAPI",
                type: "GET",
                dataType: "json",
                contentType: 'application/json',
            }).done(function (responseText) {
                console.log(responseText.logined)
                if (responseText.logined) {
                    window.location.href = "/user-profile#panel22";
                } else {
                    $('#modalLoginForm').modal('show');
                }
            }).fail(function (jqXHR, status, error) {
                alert('that bai', 'warning')
                if (jqXHR.status !== 500) {
                    warningAlert('Lỗi liệu lỗi');
                } else warningAlert("Xảy ra lỗi. <br/>Vui lòng liên hệ Admin.");
            })
        })

        $('#modalLoginForm .modal-footer button').click(function () {
            const ckFEmail = $('#defaultForm-email').hasClass('invalid') ? true : false;
            const ckFPass = $('#defaultForm-pass').hasClass('invalid') || $('#defaultForm-pass').val().length < 1 ? true : false;
            if (ckFEmail || ckFPass)
                $('#modalLoginForm form').attr('onsubmit', 'return false');
            else
                $('#modalLoginForm form').attr('onsubmit', 'return true');
        });
        popUp();

    })

    function popUp() {
        if ($('#mess-form').val() != undefined) {
            $('#btn-login').trigger('click')
        } else {
            $('#btn-login').trigger('')
        }
    }
</script>
<dec:getProperty property="page.local_cart"/>
</body>
</html>
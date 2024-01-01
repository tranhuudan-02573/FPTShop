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
    $('table#detail').DataTable({
        dom: 'Bfrtip',
        buttons: [
            'copy', 'csv', 'excel', 'pdf', 'print', {
                text: 'JSON',
                action: function (e, dt, button, config) {
                    var data = dt.buttons.exportData();

                    $.fn.dataTable.fileSave(
                        new Blob([JSON.stringify(data)]),
                        'Export.json'
                    );
                }
            }, {
                extend: 'colvis',
                collectionLayout: 'fixed columns',
                collectionTitle: 'Column visibility control'
            }
        ],
        "scrollY": "100vh",
        "scrollCollapse": true,
        "paging": true,
        "pagingType": "full_numbers",

    });
    var isLoading = false;

    $(document).ready(function () {
        // Ẩn biểu tượng tải sau khi trang web đã tải hoàn tất
        isLoading = false;
        $('.loader').fadeOut('slow');
    });

    $(window).on('beforeunload', function () {
        isLoading = true;
        // Hiển thị biểu tượng tải (nếu cần)
        // $('.loader').show();
    });

    $(window).on('unload', function () {
        if (isLoading) {
            // Ẩn biểu tượng tải nếu trang đang tải
            $('.loader').fadeOut('slow');
        }
    });

    $(window).on('load', function () {
        // Xác định rằng trang đã tải hoàn tất
        if (isLoading) {
            // Ẩn biểu tượng tải (nếu cần)
            $('.loader').fadeOut('slow');
            isLoading = false;
        }
    });

    Fancybox.bind('[data-fancybox="gallery"]', {
        Slideshow: {
            progressParentEl: (slideshow) => {
                return slideshow.instance.container;
            }
        },
        Toolbar: {
            display: {
                left: ["infobar"],
                middle: [
                    "zoomIn",
                    "zoomOut",
                    "toggle1to1",
                    "rotateCCW",
                    "rotateCW",
                    "flipX",
                    "flipY",
                ],
                right: ["slideshow", "thumbs", "close"],
            },
        },
        Thumbs: {
            type: "classic",
        }, Hash: false,
    });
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
        var path = currentURL.replace("/edit", "").replace("/create", "")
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
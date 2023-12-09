<script src="<c:url value='/lib/mdb4/js/jquery.js'/>"></script>
<script src="<c:url value='/lib/mdb4/js/popper.js'/>"></script>
<script src="<c:url value='/lib/mdb4/js/mdb.js'/>"></script>
<script src="<c:url value='/lib/mdb4/js/bootstrap.js'/>"></script>
<script src="<c:url value='/lib/mdb4/js/addons/datatables.min.js'/>"></script>
<script src="<c:url value='/lib/sweetAlert2/sweetalert2.js'/>"></script>
<script src="<c:url value='/lib/jquery.serializejson.js'/>"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf/1.3.2/jspdf.debug.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf-autotable/3.2.3/jspdf.plugin.autotable.js"></script>
<script src="/lib/export-table-json-csv-txt-pdf/src/tableHTMLExport.js"></script>
<script src="https://cdn.jsdelivr.net/npm/@fancyapps/ui@5.0.17/dist/fancybox/fancybox.umd.js"></script>

<script src="https://cdn.datatables.net/buttons/2.3.6/js/dataTables.buttons.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/jszip/3.1.3/jszip.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/pdfmake/0.1.53/pdfmake.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/pdfmake/0.1.53/vfs_fonts.js"></script>
<script src="https://cdn.datatables.net/buttons/2.3.6/js/buttons.html5.min.js"></script>
<script src="https://cdn.datatables.net/buttons/2.3.6/js/buttons.print.min.js"></script>
<script src="https://cdn.datatables.net/buttons/2.3.6/js/buttons.colVis.min.js"></script>

<script src="https://cdn.datatables.net/searchpanes/2.1.2/js/dataTables.searchPanes.min.js"></script>

<!-- Nhúng thư viện DataTables Select -->
<script src="https://cdn.datatables.net/select/1.6.2/js/dataTables.select.min.js"></script>

<!-- Nhúng thư viện Highcharts -->
<script src="https://code.highcharts.com/highcharts.js"></script>
<script src="https://code.highcharts.com/modules/heatmap.js"></script>
<script src="https://code.highcharts.com/modules/treemap.js"></script>
<script src="https://code.highcharts.com/modules/exporting.js"></script>
<script src="https://code.highcharts.com/modules/export-data.js"></script>
<script src="https://code.highcharts.com/modules/accessibility.js"></script>
<script src="https://code.highcharts.com/modules/timeline.js"></script>
<script src="https://code.highcharts.com/modules/series-label.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/Chart.js/4.3.0/chart.min.js" integrity="sha512-mlz/Fs1VtBou2TrUkGzX4VoGvybkD9nkeXWJm3rle0DPHssYYx4j+8kIS15T78ttGfmOjH0lLaBXGcShaVkdkg==" crossorigin="anonymous" referrerpolicy="no-referrer"></script>
<script>
    // window.fbAsyncInit = function () {
    //     FB.init({
    //         appId: '{your-app-id}',
    //         cookie: true,
    //         xfbml: true,
    //         version: '{api-version}'
    //     });
    //
    //     FB.AppEvents.logPageView();
    //
    // };
    //
    // (function (d, s, id) {
    //     var js, fjs = d.getElementsByTagName(s)[0];
    //     if (d.getElementById(id)) {
    //         return;
    //     }
    //     js = d.createElement(s);
    //     js.id = id;
    //     js.src = "https://connect.facebook.net/en_US/sdk.js";
    //     fjs.parentNode.insertBefore(js, fjs);
    // }(document, 'script', 'facebook-jssdk'));
    function dele(table, current, data, url) {
        Swal.fire({
            title: 'Are you sure?',
            text: "You won't be able to revert this!",
            icon: 'warning',
            showCancelButton: true,
            confirmButtonColor: '#3085d6',
            cancelButtonColor: '#d33',
            confirmButtonText: 'Yes, delete it!'
        }).then((result) => {
            if (result.value === true) {
                $("div.loading").show();
                var row = table.row(current.parents('tr'));
                $.ajax({
                    type: 'DELETE', url: url,
                    dataType: 'json',
                    contentType: 'application/json;charset=utf-8',
                    data: JSON.stringify(data)
                }).done(function (responseText) {
                    row.remove().draw();
                    alert('Xóa Thành Công', 'success');
                }).fail(function (jqXHR, status, error) {
                    alert('thất bại', 'warning')
                    if (jqXHR.status !== 500) {
                        warningAlert(jqXHR.responseText);
                    } else warningAlert("Xảy ra lỗi. <br/>Vui lòng liên hệ Admin để sửa lỗi.");
                }).always(function () {
                    $("div.loading").hide();
                });
            }
        })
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

    function restore(table, current, data, url) {
        Swal.fire({
            title: 'Are you sure?',
            text: "You won't be able to revert this!",
            icon: 'warning',
            showCancelButton: true,
            confirmButtonColor: '#3085d6',
            cancelButtonColor: '#d33',
            confirmButtonText: 'Yes, restore it!'
        }).then((result) => {
            if (result.value === true) {
                var row = table.row(current.parents('tr'));
                $.ajax({
                    type: 'PUT', url: url,
                    dataType: 'json',
                    contentType: 'application/json',
                    data: JSON.stringify(data)
                }).done(function (responseText) {

                    Toast.fire({
                        icon: 'success',
                        title: '<p>khôi phục thành công</p>'
                    })
                    row.remove().draw();
                }).fail(function (jqXHR, status, error) {
                    if (jqXHR.status !== 500) {
                        warningAlert(jqXHR.responseText);
                    } else warningAlert("Xảy ra lỗi. <br/>Vui lòng liên hệ Admin để sửa lỗi.");
                })

            }
        })

    }

    function warningAlert(mes) {
        alert(mes, 'warning');
    }

    function errorAlert(mes) {
        alert(mes, 'error');
    }


    function update(data, url) {
        $.ajax({
            type: 'PUT', url: url,
            dataType: 'json',
            contentType: 'application/json',
            data: JSON.stringify(data)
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

                    var currentURL = window.location.pathname;
                    var path = currentURL.replace("/edit", "")

                    window.location.href = path;
                }
            })

        }).fail(function (jqXHR, status, error) {
            if (jqXHR.status !== 500) {
                warningAlert('Lỗi liệu lỗi');
            } else warningAlert("Xảy ra lỗi. <br/>Vui lòng liên hệ Admin.");
        })

    }

    function get(data, url) {
        $.ajax({
            type: 'get', url: url,
            dataType: 'json',
            contentType: 'application/json',
            data: JSON.stringify(data)
        }).done(function (responseText) {
            alert('thanh cong')

        }).fail(function (jqXHR, status, error) {
            if (jqXHR.status !== 500) {
                warningAlert('Lỗi liệu lỗi');
            } else warningAlert("Xảy ra lỗi. <br/>Vui lòng liên hệ Admin.");
        })

    }


    function add(data, url) {
        $.ajax({
            type: 'POST', url: url,
            dataType: 'json',
            contentType: 'application/json',
            data: JSON.stringify(data)
        }).done(function (responseText) {
            $('#modal_show').hide()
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
                    var url = window.location.href;
                    window.location.href = url.replace("#show", "");
                }
            })

        }).fail(function (jqXHR, status, error) {
            if (jqXHR.status !== 500) {
                warningAlert('Lỗi liệu lỗi');
            } else warningAlert("Xảy ra lỗi. <br/>Vui lòng liên hệ Admin.");
        })

    }

    function addFile(data, url) {
        $.ajax({
            type: 'POST', url: url,
            data: data,
            cache: false,
            processData: false,
            contentType: false,
        }).done(function (responseText) {
            $('#modal_show').hide()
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
                    var url = window.location.href;
                    window.location.href = url.replace("#show", "");
                }
            })

        }).fail(function (jqXHR, status, error) {
            if (jqXHR.status !== 500) {
                warningAlert('Lỗi liệu lỗi');
            } else warningAlert("Xảy ra lỗi. <br/>Vui lòng liên hệ Admin.");
        })

    }


    function alert(mes, type) {
        Swal.fire({
            position: 'top',
            title: 'THÔNG BÁO',
            html: mes,
            icon: type != null ? type : 'success',
            showCancelButton: true,
            confirmButtonColor: '#3085d6',
            cancelButtonColor: '#d33',
            showCancelButton: false,
            // confirmButtonText: 'Yes!'
        })
    }

    $('i.fa-arrow-left-long').on('click', function () {
        window.history.back()
    })
    $('i.fa-rotate-left').on('click', function () {
        window.location.reload()
    })
    $('i.fa-xmark').on('click', function () {
        var ur = $(this).attr("val");
        location.href = ur;
    })

    $('#exportcsv').on('click', function () {
        $('#detail').tableHTMLExport({

// csv, txt, json, pdf
            type: 'csv',

            // default file name
            filename: 'tableHTMLExport.csv',

            // for csv
            separator: ',',
            newline: '\r\n',
            trimContent: true,
            quoteFields: true,

            // CSS selector(s)
            ignoreColumns: '',
            ignoreRows: '',

            // your html table has html content?
            htmlContent: false,

            // debug
            consoleLog: false,

        });


    })

    $('#exportpdf').on('click', function () {
        var doc = new jsPDF('p', 'pt', 'a4');

        doc.autoTable({
            html: '#detail'
        });
        doc.save('table.pdf');


    })
    $('#exportjson').on('click', function () {
        $('#detail').tableHTMLExport({
            type: 'json',
            filename: 'sample.json'
        })
    })
</script>

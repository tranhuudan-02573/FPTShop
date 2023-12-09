<%@ page import="vn.edu.hcmuaf.fit.api.brands.Brand" %>
<%@ page import="java.util.List" %>
<%@ page import="vn.edu.hcmuaf.fit.api.promots.Promot" %>
<%@ page import="vn.edu.hcmuaf.fit.api.reviews.Review" %>
<%@ page import="vn.edu.hcmuaf.fit.api.orders.Order" %>
<%@ page import="vn.edu.hcmuaf.fit.helper.format.FormatMoney" %>
<%@ page import="vn.edu.hcmuaf.fit.api.orders.OrderDAO" %>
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

    String sql = "";
    String id = request.getParameter("id");
    if (id != null) {
        sql = "and userId = " + id;
    }

    List<Order> orders = OrderDAO.getInstance().list(sql, Order.class, null, null, null, null);
%>
<!--Double navigation-->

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

                    <a href="" class="white-text mx-3 text-uppercase ">danh sách đơn hàng</a>

                    <div>
                        <button type="button" class="btn btn-outline-white btn-rounded btn-sm px-2">
                            <i class="fa-solid fa-rotate-left"></i>
                        </button>
                        <button type="button" id="exportjson" class="btn btn-outline-white btn-rounded btn-sm px-2">
                            <i class="fa-solid fa-file-arrow-down"></i>
                        </button>
                        <button type="button" id="exportcsv" class="btn btn-outline-white btn-rounded btn-sm px-2">
                            <i class="fa-solid fa-file-csv"></i>
                        </button>
                        <button type="button" id="exportpdf" class="btn btn-outline-white btn-rounded btn-sm px-2">
                            <i class="fa-solid fa-file-pdf"></i>
                        </button>
                    </div>

                </div>
                <!--/Card image-->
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
                                        <th>id</th>
                                        <td class="font-weight-normal align-left-10 detail-id"></td>
                                    </tr>
                                    <tr>
                                        <th>userId</th>
                                        <td class="font-weight-normal align-left-10 detail-userId"></td>
                                    </tr>
                                    <tr>
                                        <th>customerId</th>
                                        <td class="font-weight-normal align-left-10 detail-customerId"></td>
                                    </tr>
                                    <tr>
                                        <th>payment</th>
                                        <td class="font-weight-normal align-left-10 detail-payment"></td>
                                    </tr>
                                    <tr>
                                        <th>total</th>
                                        <td class="font-weight-normal align-left-10 detail-total"></td>
                                    </tr>
                                    <tr>
                                        <th>order_stateId</th>
                                        <td class="font-weight-normal align-left-10 detail-order_stateId"></td>
                                    </tr>
                                    <tr>
                                        <th>codeId</th>
                                        <td class="font-weight-normal align-left-10 detail-codeId"></td>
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
                                <button type="button" class="btn btn-outline-default text-uppercase">
                                    close
                                </button>
                            </div>
                        </div>

                    </div>
                </div>
                <!--Modal: modalConfirmDelete-->
                <!--Modal: modalConfirmDelete-->
                <div class="px-4">

                    <div class="table-wrapper">
                        <!--Table-->
                        <table id="detail" class="table border table-hover mb-0">

                            <!--Table head-->
                            <thead>
                            <tr>
                                <th class="th-sm">
                                    #
                                </th>
                                <th class="th-lg">
                                    user name
                                </th>
                                <th class="th-lg">
                                    total
                                </th>
                                <th class="th-lg">
                                    state
                                </th>
                                <th class="th-lg">

                                    updated_at
                                </th>
                                <th class="th-lg">

                                    action
                                </th>
                            </tr>
                            </thead>
                            <!--Table head-->

                            <!--Table body-->
                            <tbody>
                            <%if (!orders.isEmpty()) {%>
                            <tr>
                                <%

                                    for (int i = 0; i < orders.size(); i++) {

                                %>
                                <td><%=i%>
                                </td>
                                <td><%=(orders.get(i).getUserId() != null) ? orders.get(i)._user().getName() : orders.get(i)._customer().getName()%>
                                </td>
                                <td><%=orders.get(i).getTotal()%>
                                </td>
                                <td><%=orders.get(i).getStatus()%>
                                </td>
                                <td><%=orders.get(i).getUpdated_at().toLocalDateTime().getMonthValue() + "/" + orders.get(i).getUpdated_at().toLocalDateTime().getYear()%>

                                </td>
                                <td>
                                    <a><i val="<%=orders.get(i).getId()%>"
                                          class="fa-regular fa-eye"></i></a>

                                    <%if (orders.get(i).getStatus().equalsIgnoreCase("đang vận chuyển")) {%>
                                    <a> <i val="<%=orders.get(i).getId()%>" class="fa-solid fa-check"></i> </a>
                                    <%}%>
                                    <a href="/admin/manage/order?id=<%=orders.get(i).getId()%>">
                                        <i class="fa-solid fa-up-right-from-square mr-1">
                                        </i>
                                    </a>
                                </td>

                            </tr>
                            <%
                                    }
                                }
                            %>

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
    <!-- Nhúng thư viện DataTables SearchPanes -->
    <script>
        $(document).ready(function () {


            $(' tbody').on('click', 'i.fa-eye', function () {
                view($(this).attr('val'));
            });


            $(' tbody').on('click', 'i.fa-check', function () {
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
                            type: 'PUT', url: "/api/order",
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

            function view(id) {
                $.ajax({
                    type: 'GET', url: "/api/order" + "?id=" + id


                }).done(function (responseText) {
                    $('#viewDetail').modal();
                    $('#viewDetail .detail-id').text(responseText.id);
                    $('#viewDetail .detail-userId').text(responseText.userId);
                    $('#viewDetail .detail-customerId').text(responseText.customerId);
                    $('#viewDetail .detail-payment').text(responseText.payment);
                    $('#viewDetail .detail-total').text(responseText.total);
                    $('#viewDetail .detail-codeId').text(responseText.codeId);
                    $('#viewDetail .detail-order_stateId').text(responseText.order_stateId);
                    $('#viewDetail .detail-created').text(responseText.created_at);
                    $('#viewDetail .detail-updated').text(responseText.updated_at);
                }).fail(function (jqXHR, status, error) {
                    if (jqXHR.status !== 500) {
                        warningAlert('Lỗi liệu lỗi');
                    } else warningAlert("Xảy ra lỗi. <br/>Vui lòng liên hệ Admin.");
                })
            }

            var table = $('#detail').DataTable({
                dom: 'Pfrtip',
            });

// Create the chart with initial data
            var container = $('<div/>').insertBefore(table.table().container());

            var chart = Highcharts.chart(container[0], {
                chart: {
                    type: 'spline'
                },

                legend: {
                    symbolWidth: 40
                },

                title: {
                    text: 'Most common desktop screen readers',
                    align: 'left'
                },


                yAxis: {
                    title: {
                        text: 'Percentage usage'
                    },
                    accessibility: {
                        description: 'Percentage usage'
                    }
                },

                xAxis: {
                    title: {
                        text: 'Time'
                    },
                    accessibility: {
                        description: 'Time from December 2010 to September 2019'
                    },
                    categories: chartData(table)['cate']
                },

                tooltip: {
                    valueSuffix: '',
                    stickOnContact: true
                },

                plotOptions: {
                    series: {
                        point: {
                            events: {
                                click: function () {
                                    window.location.href = this.series.options.website;
                                }
                            }
                        },
                        cursor: 'pointer',
                        lineWidth: 2
                    }
                },

                series: chartData(table)['series'],

            });

// On each draw, update the data in the chart
            table.on('draw', function () {
                chart.update({
                    series: chartData(table)['series'],
                });
            });

            function chartData(table) {
                var categories = [];

                var money = {}
                var totall = {}
                var totall2 = {}
                var totall3 = {}
                var totall4 = {}
                var totall5 = {}

                table
                    .rows({search: 'applied'})
                    .data()
                    .each(function (row, index) {
                        // var totalValue = row[5];
                        var val = row[4];

                        if (!money[val]) {
                            money[val] = [0]

                            categories.push(val);
                        }
                        if (!totall[val]) {
                            totall[val] = [0]

                            categories.push(val);
                        }
                        if (!totall2[val]) {
                            totall2[val] = [0]

                            categories.push(val);
                        }
                        if (!totall3[val]) {
                            totall3[val] = [0]

                            categories.push(val);
                        }
                        if (!totall4[val]) {
                            totall4[val] = [0]

                            categories.push(val);
                        }
                        if (!totall5[val]) {
                            totall5[val] = [0]

                            categories.push(val);
                        }
                        if (row[3] === "Chờ xác nhận")
                            money[val].push(parseInt(row[2]));
                        if (row[3] === "đang vận chuyển")
                            totall[val].push(parseInt(row[2]));
                        if (row[3] === "đã vận chuyển")
                            totall2[val].push(parseInt(row[2]));
                        if (row[3] === "đã xác nhận")
                            totall3[val].push(parseInt(row[2]));

                        if (row[3] === "đã hủy vận chuyển")
                            totall4[val].push(parseInt(row[2]));
                        if (row[3] === "đã hủy xác nhận")
                            totall5[val].push(parseInt(row[2]));


                    });
                var rs = {};
                var money2 = []
                var total = []
                var total2 = []
                var total3 = []
                var total4 = []
                var total5 = []

                console.log(money2)
                console.log(total)

                var series = categories.map(function (name) {
                    money2.push(money[name].reduce((accumulator, currentValue) => accumulator + currentValue, 0))
                    total.push(totall[name].reduce((accumulator, currentValue) => accumulator + currentValue, 0))
                    total2.push(totall2[name].reduce((accumulator, currentValue) => accumulator + currentValue, 0))
                    total3.push(totall3[name].reduce((accumulator, currentValue) => accumulator + currentValue, 0))
                    total4.push(totall4[name].reduce((accumulator, currentValue) => accumulator + currentValue, 0))
                    total5.push(totall5[name].reduce((accumulator, currentValue) => accumulator + currentValue, 0))
                    return [{
                        name: "Chờ xác nhận",
                        data: money2
                    }, {
                        name: "đang vận chuyển",
                        data: total
                    }, {
                        name: "đã vận chuyển",
                        data: total2
                    }, {
                        name: "đã xác nhận",
                        data: total3
                    }, {
                        name: "đã hủy vận chuyển", data: total4
                    }, {
                        name: "đã hủy xác nhận",
                        data: total5
                    }];
                })
                console.log(rs)
                rs['series'] = series[0];
                rs['cate'] = categories;
                return rs;
            }
        });
    </script>
</content>
</body>

</html>
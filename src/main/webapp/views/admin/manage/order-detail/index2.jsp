<%@ page import="vn.edu.hcmuaf.fit.controller.api.brands.Brand" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.promots.Promot" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.reviews.Review" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.orders.Order" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.orderDetail.OrderDetail" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.orderDetail.OrderDetailDAO" %>
<%@ page import="vn.edu.hcmuaf.fit.controller.api.orders.OrderDAO" %>
<%@ page import="java.util.*" %>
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
<body>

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

                    <a href="" class="white-text mx-3 text-uppercase ">danh sách chi tiết đơn hàng</a>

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
                                        <th>quantity</th>
                                        <td class="font-weight-normal align-left-10 detail-quantity"></td>
                                    </tr>
                                    <tr>
                                        <th>price</th>
                                        <td class="font-weight-normal align-left-10 detail-price"></td>
                                    </tr>
                                    <tr>
                                        <th>discount</th>
                                        <td class="font-weight-normal align-left-10 detail-discount"></td>
                                    </tr>
                                    <tr>
                                        <th>phoneId</th>
                                        <td class="font-weight-normal align-left-10 detail-phoneId"></td>
                                    </tr>
                                    <tr>
                                        <th>orderId</th>
                                        <td class="font-weight-normal align-left-10 detail-orderId"></td>
                                    </tr>
                                    <tr>
                                        <th>colorId</th>
                                        <td class="font-weight-normal align-left-10 detail-colorId"></td>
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
                                <th class="th-sm">
                                    name
                                </th>
                                <th class="th-lg">
                                    image
                                </th>
                                <th class="th-lg">
                                    total
                                </th>
                                <th class="th-lg">
                                    price
                                </th>
                                <th class="th-lg">

                                    create
                                </th>
                                <th class="th-lg">

                                    action
                                </th>
                            </tr>
                            </thead>
                            <!--Table head-->

                            <!--Table body-->
                            <%


                                //    List<Integer> order = (List<Integer>) new OrderDAO().listValue(" id", " and status = 'đã xác nhận'", Integer.class);

                                List<Object> obs = new ArrayList<>(new OrderDAO().listValue(" id", " and status = 'đã vận chuyển'", Integer.class));
                                System.out.println(obs);
                                Map<String, List<Object>> map = new HashMap<>();
                                map.put("order", obs);
                                List<OrderDetail> ods = new OrderDetailDAO().list(" and orderId in (<order>)", OrderDetail.class, null, null, map, null);
                                System.out.println(ods);
                                if (ods != null && !ods.isEmpty()) {
                                    for (int i = 0; i < ods.size(); i++) {
                            %>
                            <tr>

                                <td><%=i%>
                                </td>
                                <td><%=ods.get(i)._phoneCap().buildName()%>
                                </td>
                                <td><img src="<%=ods.get(i)._phoneColor().getImg()%>" width="50px" height="50px"/>
                                </td>
                                <td><%=ods.get(i).getQuantity()%>
                                </td>
                                <td>

                                    <%=ods.get(i).getTotalPrice()%>
                                </td>
                                <td>
                                    <%=ods.get(i).getUpdated_at().toLocalDateTime().getMonthValue()+"/"+ods.get(i).getUpdated_at().toLocalDateTime().getYear()%>
                                </td>
                                <td>
                                    <a><i val="<%=ods.get(i).getId()%>"
                                          class="fa-regular fa-eye"></i></a>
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

    <script>
        $(document).ready(function () {


            $(' tbody').on('click', 'i.fa-eye', function () {
                view($(this).attr('val'));
            });


            function view(id) {
                $.ajax({
                    type: 'GET', url: "/api/order-detail?id=" + id,
                }).done(function (responseText) {
                    $('#viewDetail').modal();
                    $('#viewDetail .detail-quantity').text(responseText.quantity);
                    $('#viewDetail .detail-price').text(responseText.price);
                    $('#viewDetail .detail-discount').text(responseText.discount);
                    $('#viewDetail .detail-phoneId').text(responseText.phoneId);
                    $('#viewDetail .detail-orderId').text(responseText.orderId);
                    $('#viewDetail .detail-colorId').text(responseText.colorId);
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

            var container = $('<div/>').insertBefore(table.table().container());

            var chart = Highcharts.chart(container[0], {
                chart: {
                    zoomType: 'xy'
                },
                title: {
                    text: 'Order detail, 2021',
                    align: 'center'
                },
                xAxis: [{
                    categories: chartData(table)['cate'],
                    crosshair: true
                }],
                yAxis: [{ // Primary yAxis
                    labels: {
                        format: '{value} total',
                        style: {
                            color: Highcharts.getOptions().colors[1]
                        }
                    },
                    title: {
                        text: 'total',
                        style: {
                            color: Highcharts.getOptions().colors[1]
                        }
                    }
                }, { // Secondary yAxis
                    title: {
                        text: 'money',
                        style: {
                            color: Highcharts.getOptions().colors[0]
                        }
                    },
                    labels: {
                        format: '{value} money',
                        style: {
                            color: Highcharts.getOptions().colors[0]
                        }
                    },
                    opposite: true
                }],
                tooltip: {
                    shared: true
                },
                legend: {
                    align: 'left',
                    x: 80,
                    verticalAlign: 'top',
                    y: 60,
                    floating: true,
                    backgroundColor:
                        Highcharts.defaultOptions.legend.backgroundColor || // theme
                        'rgba(255,255,255,0.25)'
                },
                series: chartData(table)['series']
            });

            table.on('draw', function () {
                chart.update({
                    series: chartData(table)['series'],
                });
            });

            function chartData(table) {
                var seriesData = {};
                var categories = [];

                var money = {}
                var total = {}


                table
                    .rows({search: 'applied'})
                    .data()
                    .each(function (row, index) {
                        // var totalValue = row[5];
                        var val = row[5];

                        if (!money[val] && !total[val]) {
                            money[val] = [0]
                            total[val] = [0]
                            categories.push(val);
                        }
                        money[val].push(parseInt(row[4]));
                        total[val].push(parseInt(row[3]));
                    });
                var rs = {};

                var money2 = []
                var total2 = []
                var series = categories.map(function (name) {
                    money2.push(money[name].reduce((accumulator, currentValue) => accumulator + currentValue, 0))
                    total2.push(total[name].reduce((accumulator, currentValue) => accumulator + currentValue, 0))
                    return [{
                        name: "money",
                        data: money2,
                        type: 'column',
                        yAxis: 1,
                        tooltip: {
                            valueSuffix: ' money'
                        }
                    }, {
                        name: "total",
                        data: total2,
                        type: 'spline',
                        tooltip: {
                            valueSuffix: ' total'
                        }
                    }];
                })
                rs['series'] = series[0];
                rs['cate'] = categories;
                console.log(rs)
                return rs;
            }

        })
    </script>
</content>
</body>

</html>

<%@ page import="vn.edu.hcmuaf.fit.commnon.Breadcrumb" %>
<%@ page import="java.util.List" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%
    List<Breadcrumb> breadcrumbs = (List<Breadcrumb>) request.getAttribute("breadcrumb2");

    if (breadcrumbs != null) {%>
<!-- Breadcrumb -->
<ol class="breadcrumb lighten-4">
    <%
        for (int i = 0; i < breadcrumbs.size(); i++
        ) {

    %>
    <%if (i == breadcrumbs.size() - 1) {%>
    <li class="breadcrumb-item active"><%=breadcrumbs.get(i).getLabel()%>
    </li>
    <%} else {%>
    <li class="breadcrumb-item"><a class="white-text"
                                   href="<%=breadcrumbs.get(i).getUrl()%>"><%=breadcrumbs.get(i).getLabel()%>
    </a><i
            class="fas fa-angle-double-right mx-2" aria-hidden="true"></i></li>

    <%
            }
        }%>
</ol>

<!-- Breadcrumb -->
<%}%>

<%@ page import="vn.edu.hcmuaf.fit.commnon.Breadcrumb" %>
<%@ page import="java.util.List" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    List<Breadcrumb> breadcrumbs = (List<Breadcrumb>) request.getAttribute("breadcrumb");

    if(breadcrumbs!=null){%>
<div class="bg-white	 my-4">
    <!-- Breadcrumb -->
    <nav aria-label="breadcrumb">
        <ol class="breadcrumb blue-grey lighten-4">
            <%
                for ( int i=0;i<breadcrumbs.size();i++
                ) {

            %>
            <%if(i==breadcrumbs.size()-1){%>
            <li class="breadcrumb-item active"><%=breadcrumbs.get(i).getLabel()%></li>
            <%}else{%>
            <li class="breadcrumb-item"><a class="black-text" href="<%=breadcrumbs.get(i).getUrl()%>"><%=breadcrumbs.get(i).getLabel()%></a><i
                    class="fas fa-angle-double-right mx-2" aria-hidden="true"></i></li>

            <%
                    }
            }%>
        </ol>
    </nav>

    <!-- Breadcrumb -->
</div>
<%}%>

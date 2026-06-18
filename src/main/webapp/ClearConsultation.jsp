<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // This code only runs when you CLICK the button and arrive at this page
    session.removeAttribute("extractedPhone");
    session.removeAttribute("extractedFullName");
    response.sendRedirect("DoctorDashboard.jsp");
%>
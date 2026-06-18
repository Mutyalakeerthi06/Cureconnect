<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // This clears all data stored in the session (phone, doctorid, etc.)
    session.invalidate();
    
    // Redirect back to the main landing page
    response.sendRedirect("index.html");
%>
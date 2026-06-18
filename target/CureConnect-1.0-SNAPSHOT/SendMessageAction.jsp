<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // 1. Retrieve the Consultation Context and Message 
    Object consultObj = session.getAttribute("currentConsultId");
    String message = request.getParameter("message");

    // 2. Validation: Ensure we have an active chat and a non-empty message
    if (consultObj == null || message == null || message.trim().isEmpty()) {
        // If the session expired or message is blank, return to chat room quietly
        response.sendRedirect("ConsultationChat.jsp");
        return;
    }

    // Cast the session object to Integer for the database query
    Integer consultId = (Integer) consultObj;

    try {
        // 3. Database Connection using scet credentials 
        Class.forName("org.apache.derby.jdbc.ClientDriver");
        Connection con = DriverManager.getConnection("jdbc:derby://localhost:1527/CureConnect_DB", "scet", "scet");
        
        // 4. Insert message - SENDER_TYPE is 'PATIENT' for this dashboard
        // VISIT_DATE is handled by CURRENT_TIMESTAMP in your schema
        String query = "INSERT INTO CONSULTATION_CHATS (CONSULT_ID, SENDER_TYPE, MESSAGE_TEXT) VALUES (?, 'PATIENT', ?)";
        
        PreparedStatement ps = con.prepareStatement(query);
        ps.setInt(1, consultId);
        ps.setString(2, message);
        
        int status = ps.executeUpdate();
        
        // 5. Cleanup and Redirect
        ps.close();
        con.close();
        
        // Redirecting immediately back to the chat UI 
        response.sendRedirect("ConsultationChat.jsp");
        
    } catch (Exception e) {
        // Log the error for debugging in NetBeans 25
        out.println("Chat System Error: " + e.getMessage());
    }
%>
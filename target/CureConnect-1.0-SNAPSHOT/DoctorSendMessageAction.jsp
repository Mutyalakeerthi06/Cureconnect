<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    Integer consultId = (Integer) session.getAttribute("currentConsultId");
    String message = request.getParameter("message");

    if (consultId == null || message == null || message.trim().isEmpty()) {
        response.sendRedirect("DoctorChatRoom.jsp");
        return;
    }

    try {
        Class.forName("org.apache.derby.jdbc.ClientDriver");
        Connection con = DriverManager.getConnection("jdbc:derby://localhost:1527/CureConnect_DB", "scet", "scet");
        
        // SENDER_TYPE is 'DOCTOR' for this specific action
        String query = "INSERT INTO CONSULTATION_CHATS (CONSULT_ID, SENDER_TYPE, MESSAGE_TEXT) VALUES (?, 'DOCTOR', ?)";
        
        PreparedStatement ps = con.prepareStatement(query);
        ps.setInt(1, consultId);
        ps.setString(2, message);
        
        ps.executeUpdate();
        
        // Redirect back to the chat room
        response.sendRedirect("DoctorChatRoom.jsp");
        
        ps.close();
        con.close();
    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>
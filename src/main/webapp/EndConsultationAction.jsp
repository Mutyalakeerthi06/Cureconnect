<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    Integer consultId = (Integer) session.getAttribute("currentConsultId");
    String userType = request.getParameter("userType"); // 'PATIENT' or 'DOCTOR'

    if (consultId != null) {
        try {
            Class.forName("org.apache.derby.jdbc.ClientDriver");
            Connection con = DriverManager.getConnection("jdbc:derby://localhost:1527/CureConnect_DB", "scet", "scet");
            
            // Optional: Update status in database so chat can no longer be accessed
            String sql = "UPDATE ONLINE_CONSULTATIONS SET PAYMENT_STATUS = 'CLOSED' WHERE CONSULT_ID = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, consultId);
            ps.executeUpdate();
            
            // Clear chat-related session attributes 
            session.removeAttribute("currentConsultId");
            session.removeAttribute("chattingWithPatientName");
            session.removeAttribute("chattingWithDoctor");

            con.close();
        } catch (Exception e) { out.println(e); }
    }

    // Redirect based on who ended the chat
    if ("DOCTOR".equals(userType)) {
        response.sendRedirect("DoctorChatList.jsp");
    } else {
        response.sendRedirect("PatientDashboard.jsp");
    }
%>
<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // 1. Capture Identity and Selection
    String pPhone = (String) session.getAttribute("phone");
    String dId = request.getParameter("doctor_id");

    if (pPhone == null) {
        response.sendRedirect("index.html");
        return;
    }

    try {
        // 2. Database Connection using scet credentials [cite: 146]
        Class.forName("org.apache.derby.jdbc.ClientDriver");
        Connection con = DriverManager.getConnection("jdbc:derby://localhost:1527/CureConnect_DB", "scet", "scet");
        
        // 3. Create the Consultation Record
        // We insert the phone and doctor ID; ID and Date are auto-generated
        String query = "INSERT INTO ONLINE_CONSULTATIONS (PATIENT_PHONE, DOCTOR_ID, PAYMENT_STATUS) VALUES (?, ?, 'PAID')";
        
        PreparedStatement ps = con.prepareStatement(query, Statement.RETURN_GENERATED_KEYS);
        ps.setString(1, pPhone);
        ps.setString(2, dId);
        
        int status = ps.executeUpdate();
        
        if (status > 0) {
            // 4. Retrieve the newly created CONSULT_ID for the chat session
            ResultSet rs = ps.getGeneratedKeys();
            if (rs.next()) {
                int consultId = rs.getInt(1);
                session.setAttribute("currentConsultId", consultId);
                session.setAttribute("chattingWithDoctor", dId);
                
                // Redirect to the chat interface with a success alert
                out.println("<script>alert('Payment Successful! Initializing Secure Chat...'); window.location.href='ConsultationChat.jsp';</script>");
            }
        } else {
            out.println("<script>alert('Payment failed. Please try again.'); window.location.href='ConsultDoctor.jsp';</script>");
        }
        
        ps.close();
        con.close();
    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>
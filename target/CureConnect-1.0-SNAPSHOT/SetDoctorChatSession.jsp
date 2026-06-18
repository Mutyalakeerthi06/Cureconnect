<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // 1. Capture the specific Consultation and Patient details from the list selection
    String cId = request.getParameter("consultId");
    String pName = request.getParameter("patientName");
    
    // 2. Validation: Ensure we actually received the IDs
    if (cId != null && pName != null) {
        try {
            // Store the ID as an Integer so the chat database query can use it directly 
            session.setAttribute("currentConsultId", Integer.parseInt(cId));
            session.setAttribute("chattingWithPatientName", pName);
            
            // 3. Move the doctor into the private chat room
            response.sendRedirect("DoctorChatRoom.jsp");
        } catch (NumberFormatException e) {
            // Handle cases where the ID might be corrupted or missing
            out.println("<script>alert('Invalid Session. Please try again.'); window.location.href='DoctorChatList.jsp';</script>");
        }
    } else {
        // Fallback if the doctor tries to access the page directly without selecting a patient
        response.sendRedirect("DoctorChatList.jsp");
    }
%>
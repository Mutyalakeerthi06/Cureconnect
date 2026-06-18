<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String dob = request.getParameter("dob"); 
    String phone = request.getParameter("phone"); 
    String enteredOtp = request.getParameter("otp"); // New parameter from the form

    // Retrieve OTP values stored by GenerateOTP.jsp
    String sessionOtp = (String) session.getAttribute("generatedOTP");
    String otpPhone = (String) session.getAttribute("otpTargetPhone");

    // 1. First, check if the OTP is correct
    if (enteredOtp != null && enteredOtp.equals(sessionOtp) && phone.equals(otpPhone)) {
        
        try {
            Class.forName("org.apache.derby.jdbc.ClientDriver"); 
            Connection con = DriverManager.getConnection("jdbc:derby://localhost:1527/CureConnect_DB", "scet", "scet"); 
            
            // 2. If OTP is valid, query the database
            PreparedStatement ps = con.prepareStatement("SELECT * FROM PATIENT_HEALTH_DETAILS WHERE PHONE=? AND DOB=?"); 
            ps.setString(1, phone);
            ps.setString(2, dob); 
            
            ResultSet rs = ps.executeQuery(); 
            
            if (rs.next()) {
                // Store data in session for DoctorDashboard.jsp [cite: 42]
                session.setAttribute("extractedPhone", rs.getString(1)); 
                session.setAttribute("extractedGender", rs.getString(2)); 
                session.setAttribute("extractedHeight", rs.getString(3));
                session.setAttribute("extractedWeight", rs.getString(4)); 
                session.setAttribute("extractedBlood", rs.getString(5)); 
                session.setAttribute("extractedVaccines", rs.getString(6)); 
                session.setAttribute("extractedAllergies", rs.getString(7)); 
                session.setAttribute("extractedSurgeries", rs.getString(8)); 
                session.setAttribute("extractedDisability", rs.getString(9));
                session.setAttribute("extractedEmergName", rs.getString(10)); 
                session.setAttribute("extractedEmergPhone", rs.getString(11));
                session.setAttribute("extractedFullName", rs.getString(12)); 
                session.setAttribute("extractedDOB", rs.getString(13)); 
                
                response.sendRedirect("DoctorDashboard.jsp?status=success#extracted-results");
            } else {
                out.println("<script>alert('No records found for this patient.'); window.location.href='DoctorDashboard.jsp';</script>"); 
            }
            
            rs.close();
            ps.close(); 
            con.close(); 
        } catch (Exception e) {
            out.println(e); 
        }
        
    } else {
        // 3. If OTP is wrong or missing, show error
        out.println("<script>alert('Invalid or Expired OTP. Please try again.'); window.location.href='DoctorDashboard.jsp';</script>");
    }
%>
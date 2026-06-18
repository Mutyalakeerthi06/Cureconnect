<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // Capturing all parameters from the PatientProfile.jsp editable form
    String fullname = request.getParameter("fullname"); 
    String dob = request.getParameter("dob"); 
    String phone = request.getParameter("phone");
    String gender = request.getParameter("gender"); 
    String height = request.getParameter("height"); 
    String weight = request.getParameter("weight"); 
    String bloodgroup = request.getParameter("bloodgroup"); 
    String vaccinations = request.getParameter("vaccinations");
    String allergies = request.getParameter("allergies"); 
    String surgeries = request.getParameter("surgeries"); 
    String disability = request.getParameter("disability"); 
    String emergency_name = request.getParameter("emergency_name"); 
    String emergency_phone = request.getParameter("emergency_phone");

    try {
        // Database connection for CureConnect_DB using scet credentials
        Class.forName("org.apache.derby.jdbc.ClientDriver");
        Connection con = DriverManager.getConnection("jdbc:derby://localhost:1527/CureConnect_DB", "scet", "scet");
        
        // SQL Update command to refresh existing patient data
        String query = "UPDATE PATIENT_HEALTH_DETAILS SET GENDER=?, HEIGHT=?, WEIGHT=?, BLOODGROUP=?, "
                     + "VACCINATIONS=?, ALLERGIES=?, SURGERIES=?, DISABILITY=?, EMERGENCY_NAME=?, "
                     + "EMERGENCY_PHONE=?, FULLNAME=?, DOB=? WHERE PHONE=?";
        
        PreparedStatement ps = con.prepareStatement(query);
        
        ps.setString(1, gender);
        ps.setString(2, height);
        ps.setString(3, weight);
        ps.setString(4, bloodgroup);
        ps.setString(5, vaccinations);
        ps.setString(6, allergies);
        ps.setString(7, surgeries);
        ps.setString(8, disability);
        ps.setString(9, emergency_name);
        ps.setString(10, emergency_phone);
        ps.setString(11, fullname);
        ps.setString(12, dob);
        ps.setString(13, phone); // WHERE clause identifier
        
        int i = ps.executeUpdate();
        if (i > 0) {
            out.println("<script>alert('Profile Updated Successfully'); window.location.href='PatientDashboard.jsp';</script>");
        } else {
            out.println("<script>alert('Update Failed - No record found'); window.location.href='PatientProfile.jsp';</script>");
        }
        
        ps.close();
        con.close();
    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>
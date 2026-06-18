<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%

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
        // Database connection for CureConnect_DB [cite: 12]
        Class.forName("org.apache.derby.jdbc.ClientDriver");
        Connection con = DriverManager.getConnection("jdbc:derby://localhost:1527/CureConnect_DB", "scet", "scet");
        
        // Updated query to handle all fields from the dashboard form
        PreparedStatement ps = con.prepareStatement(
            "INSERT INTO PATIENT_HEALTH_DETAILS VALUES(?,?,?,?,?,?,?,?,?,?,?,?,?)"
        );
        
        ps.setString(1, phone);
        ps.setString(2, gender);
        ps.setString(3, height);
        ps.setString(4, weight);
        ps.setString(5, bloodgroup);
        ps.setString(6, vaccinations);
        ps.setString(7, allergies);
        ps.setString(8, surgeries);
        ps.setString(9, disability);
        ps.setString(10, emergency_name);
        ps.setString(11, emergency_phone);
        ps.setString(12, fullname);
        ps.setString(13, dob);
        
        int i = ps.executeUpdate();
        if (i > 0) {
            out.println("<script>alert('Health Profile Updated'); window.location.href='PatientDashboard.jsp';</script>");
        } else {
            out.println("<script>alert('Submission Error'); window.location.href='PatientDashboard.jsp';</script>");
        }
        
        ps.close();
        con.close();
    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>
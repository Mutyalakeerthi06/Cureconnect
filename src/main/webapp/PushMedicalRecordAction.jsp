<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // 1. Capture Identity Details from Hidden Fields
    String pPhone = request.getParameter("patient_phone");
    String dId = request.getParameter("doctor_id");

    // 2. Capture Clinical Details from the Form
    String loc = request.getParameter("location");
    String reason = request.getParameter("reason");
    String symptoms = request.getParameter("symptoms");
    String tests = request.getParameter("tests");
    String results = request.getParameter("results");
    String meds = request.getParameter("medicines");
    String surg = request.getParameter("surgeries");

    try {
        // Database connection for CureConnect_DB using scet credentials
        Class.forName("org.apache.derby.jdbc.ClientDriver");
        Connection con = DriverManager.getConnection("jdbc:derby://localhost:1527/CureConnect_DB", "scet", "scet");
        
        // SQL query mapping to your 10-column table (VISIT_ID and VISIT_DATE are auto-handled)
        String query = "INSERT INTO MEDICAL_HISTORY (PATIENT_PHONE, DOCTOR_ID, LOCATION, REASON_FOR_VISIT, SYMPTOMS, TESTS_PRESCRIBED, TEST_RESULTS, MEDICINES_GIVEN, SURGERIES) VALUES (?,?,?,?,?,?,?,?,?)";
        
        PreparedStatement ps = con.prepareStatement(query);
        ps.setString(1, pPhone);
        ps.setString(2, dId);
        ps.setString(3, loc);
        ps.setString(4, reason);
        ps.setString(5, symptoms);
        ps.setString(6, tests);
        ps.setString(7, results);
        ps.setString(8, meds);
        ps.setString(9, surg);
        
        int status = ps.executeUpdate();
        
        if (status > 0) {
            // Success: Alert the doctor and redirect back to the dashboard
            out.println("<script>alert('Clinical Record Successfully Committed to Timeline'); window.location.href='DoctorDashboard.jsp';</script>");
        } else {
            out.println("<script>alert('Error: Could not save record'); window.location.href='DoctorDashboard.jsp';</script>");
        }
        
        ps.close();
        con.close();
    } catch (Exception e) {
        // Friendly error output for debugging in Apache NetBeans 25
        out.println("Database Error: " + e.getMessage());
    }
%>
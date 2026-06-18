<%@page import="java.sql.*"%>
<%
    String phone = request.getParameter("phone");
    String name = request.getParameter("fullname");
    String dob = request.getParameter("dob");
    String gender = request.getParameter("gender");
    String height = request.getParameter("height");
    String weight = request.getParameter("weight");
    String blood = request.getParameter("bloodgroup");
    String vacc = request.getParameter("vaccinations");
    String allergy = request.getParameter("allergies");
    String surgery = request.getParameter("surgeries");
    String disability = request.getParameter("disability");
    String eName = request.getParameter("eName");
    String ePhone = request.getParameter("ePhone");

    try {
        Class.forName("org.apache.derby.jdbc.ClientDriver");
        Connection con = DriverManager.getConnection("jdbc:derby://localhost:1527/CureConnect_DB", "scet", "scet");
        
        String sql = "UPDATE PATIENT_HEALTH_DETAILS SET GENDER=?, HEIGHT=?, WEIGHT=?, BLOODGROUP=?, VACCINATIONS=?, ALLERGIES=?, SURGERIES=?, DISABILITY=?, EMERGENCY_NAME=?, EMERGENCY_PHONE=?, FULLNAME=?, DOB=? WHERE PHONE=?";
        PreparedStatement ps = con.prepareStatement(sql);
        ps.setString(1, gender);
        ps.setString(2, height);
        ps.setString(3, weight);
        ps.setString(4, blood);
        ps.setString(5, vacc);
        ps.setString(6, allergy);
        ps.setString(7, surgery);
        ps.setString(8, disability);
        ps.setString(9, eName);
        ps.setString(10, ePhone);
        ps.setString(11, name);
        ps.setString(12, dob);
        ps.setString(13, phone);
        
        int i = ps.executeUpdate();
        if(i > 0) {
            // Update session so DoctorDashboard reflects changes instantly 
            session.setAttribute("extractedFullName", name);
            session.setAttribute("extractedGender", gender);
            session.setAttribute("extractedHeight", height);
            session.setAttribute("extractedWeight", weight);
            session.setAttribute("extractedBlood", blood);
            session.setAttribute("extractedVaccines", vacc);
            session.setAttribute("extractedAllergies", allergy);
            session.setAttribute("extractedSurgeries", surgery);
            session.setAttribute("extractedDisability", disability);
            session.setAttribute("extractedEmergName", eName);
            session.setAttribute("extractedEmergPhone", ePhone);
            session.setAttribute("extractedDOB", dob);

            out.println("<script>alert('Patient Records Updated Successfully'); window.location.href='DoctorDashboard.jsp#extracted-results';</script>");
        }
        con.close();
    } catch(Exception e) { out.println(e); }
%>
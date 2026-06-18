<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // Retrieving data from the Doctor Login form 
    String doctorid = request.getParameter("doctorid");
    String password = request.getParameter("password");

    try {
        // Using specified technology stack: Java DB Derby [cite: 9, 12]
        Class.forName("org.apache.derby.jdbc.ClientDriver");
        
        // Connection using project-specific DB name and credentials 
        Connection con = DriverManager.getConnection("jdbc:derby://localhost:1527/CureConnect_DB", "scet", "scet");
        
        // Query to verify Doctor credentials
        PreparedStatement ps = con.prepareStatement("SELECT * FROM DOCTOR_DETAILS WHERE DOCTORID=? AND PASSWORD=?");
        ps.setString(1, doctorid);
        ps.setString(2, password);
        
        ResultSet rs = ps.executeQuery();
        
        if (rs.next()) {
            // Store Doctor ID in session for access control on the dashboard
            session.setAttribute("doctorid", doctorid);
            response.sendRedirect("DoctorDashboard.jsp");
        } else {
            // Error handling with JavaScript alert
            out.println("<script>alert('Invalid Doctor ID or Password'); window.location.href='doctor_login.html';</script>");
        }
        
        rs.close();
        ps.close();
        con.close();
    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>
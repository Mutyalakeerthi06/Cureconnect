<%@page import="AESUtil.AESUtil"%>
<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String phone = request.getParameter("phone");
    String password = request.getParameter("password");

    try {
        String encryptedPassword = AESUtil.encrypt(password);
        Class.forName("org.apache.derby.jdbc.ClientDriver");
        Connection con = DriverManager.getConnection("jdbc:derby://localhost:1527/CureConnect_DB", "scet", "scet");
        
        PreparedStatement ps = con.prepareStatement("SELECT * FROM PATIENT_DETAILS WHERE PHONE=? AND PASSWORD=?");
        ps.setString(1, phone);
        ps.setString(2, encryptedPassword);
        
        ResultSet rs = ps.executeQuery();
        
        if (rs.next()) {
            // Setting session attribute as expected by PatientDashboard.jsp
            session.setAttribute("phone", phone);
            response.sendRedirect("PatientDashboard.jsp");
        } else {
            out.println("<script>alert('Invalid Phone or Password'); window.location.href='index.html';</script>");
        }
        
        rs.close();
        ps.close();
        con.close();
    } catch (Exception e) {
        out.println(e);
    }
%>
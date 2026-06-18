<%@page import="AESUtil.AESUtil"%>
<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String fullname = request.getParameter("fullname");
    String dob = request.getParameter("dob");
    String email = request.getParameter("email");
    String phone = request.getParameter("phone");
    String password = request.getParameter("password");

    try {
        String encryptedPassword = AESUtil.encrypt(password);
        Class.forName("org.apache.derby.jdbc.ClientDriver");
        Connection con = DriverManager.getConnection("jdbc:derby://localhost:1527/CureConnect_DB", "scet", "scet");
        
        PreparedStatement ps = con.prepareStatement("INSERT INTO PATIENT_DETAILS VALUES(?,?,?,?,?)");
        ps.setString(1, fullname);
        ps.setString(2, dob);
        ps.setString(3, email);
        ps.setString(4, phone);
        ps.setString(5, encryptedPassword);
        
        int i = ps.executeUpdate();
        if (i > 0) {
            out.println("<script>alert('Registration Successful'); window.location.href='index.html';</script>");
        } else {
            out.println("<script>alert('Registration Failed'); window.location.href='index.html';</script>");
        }
        
        ps.close();
        con.close();
    } catch (Exception e) {
        out.println(e);
    }
%>
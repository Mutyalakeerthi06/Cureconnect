<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String doctorId = (String) session.getAttribute("doctorid");
    if (doctorId == null) {
        response.sendRedirect("doctor_login.html");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Archive | CureConnect</title>
    <link href="css/bootstrap.css" rel="stylesheet" type="text/css" />
    <link href="css/style.css" rel="stylesheet" type="text/css" />
    <style>
        .archive-card { background: #fff; padding: 30px; border-radius: 12px; margin-top: 40px; border-top: 5px solid #777; }
        .past-item { padding: 15px; border-bottom: 1px solid #eee; display: flex; justify-content: space-between; align-items: center; }
        .view-link { color: #00A4E4; font-weight: 700; text-decoration: none; }
    </style>
</head>
<body>
<div class="container">
    <div class="archive-card">
        <h3 style="font-family:'Viga'; color:#777;">Closed Consultations</h3>
        <hr>
        <%
            try {
                Class.forName("org.apache.derby.jdbc.ClientDriver");
                Connection con = DriverManager.getConnection("jdbc:derby://localhost:1527/CureConnect_DB", "scet", "scet");
                
                // Query specifically for CLOSED status
                String sql = "SELECT C.CONSULT_ID, P.FULLNAME, C.CONSULT_DATE " +
                             "FROM ONLINE_CONSULTATIONS C " +
                             "JOIN PATIENT_HEALTH_DETAILS P ON C.PATIENT_PHONE = P.PHONE " +
                             "WHERE C.DOCTOR_ID = ? AND C.PAYMENT_STATUS = 'CLOSED' " +
                             "ORDER BY C.CONSULT_DATE DESC";
                
                PreparedStatement ps = con.prepareStatement(sql);
                ps.setString(1, doctorId);
                ResultSet rs = ps.executeQuery();

                while(rs.next()) {
        %>
            <div class="past-item">
                <div>
                    <strong><%= rs.getString("FULLNAME") %></strong><br>
                    <small class="text-muted">Completed: <%= rs.getTimestamp("CONSULT_DATE") %></small>
                </div>
                <a href="ViewPastChat.jsp?id=<%= rs.getInt("CONSULT_ID") %>" class="view-link">VIEW TRANSCRIPT</a>
            </div>
        <%
                }
                con.close();
            } catch(Exception e) { out.println(e); }
        %>
        <div class="text-center" style="margin-top:20px;">
            <a href="DoctorDashboard.jsp" style="color:#00A4E4;">Return to Dashboard</a>
        </div>
    </div>
</div>
</body>
</html>
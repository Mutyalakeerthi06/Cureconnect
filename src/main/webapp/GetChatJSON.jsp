<%@page import="java.sql.*"%>
<%
    String id = request.getParameter("id");
    try {
        Class.forName("org.apache.derby.jdbc.ClientDriver");
        Connection con = DriverManager.getConnection("jdbc:derby://localhost:1527/CureConnect_DB", "scet", "scet");
        PreparedStatement ps = con.prepareStatement("SELECT * FROM CONSULTATION_CHATS WHERE CONSULT_ID=? ORDER BY SENT_AT ASC"); 
        ps.setInt(1, Integer.parseInt(id)); 
        ResultSet rs = ps.executeQuery();
        while(rs.next()) {
            String sender = rs.getString("SENDER_TYPE"); 
            String msg = rs.getString("MESSAGE_TEXT");
%>
    <div class="msg msg-<%= sender %> animate__animated animate__fadeIn">
        <%= msg %>
    </div>
<%
        }
        con.close();
    } catch(Exception e) { out.println("Error: " + e.getMessage()); }
%>
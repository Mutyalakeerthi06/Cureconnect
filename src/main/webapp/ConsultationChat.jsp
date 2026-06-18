<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // Retrieve the specific consultation ID from the session 
    Integer consultId = (Integer) session.getAttribute("currentConsultId");
    
    if (consultId == null) {
        // Redirect if no active consultation is found
        response.sendRedirect("PatientDashboard.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <link href="css/bootstrap.css" rel="stylesheet" type="text/css" />
    <link href="css/style.css" rel="stylesheet" type="text/css" />
    <style>
        .chat-box { 
            height: 450px; 
            overflow-y: scroll; 
            border: 1px solid #ddd; 
            padding: 20px; 
            background: #f9f9f9; 
            border-radius: 8px;
            display: flex;
            flex-direction: column; /* Organizes messages vertically */
        }
        .msg { 
            margin-bottom: 12px; 
            padding: 10px 15px; 
            border-radius: 12px; 
            max-width: 70%; 
            font-size: 14px;
            position: relative;
        }
        /* Patient messages on the right in Blue [cite: 117, 118] */
        .msg-patient { 
            background: #00A4E4; 
            color: white; 
            align-self: flex-end; 
            border-bottom-right-radius: 2px;
        }
        /* Doctor messages on the left in Gray [cite: 119] */
        .msg-doctor { 
            background: #e4e6eb; 
            color: #333; 
            align-self: flex-start;
            border-bottom-left-radius: 2px;
        }
        .timestamp {
            font-size: 9px;
            display: block;
            margin-top: 5px;
            opacity: 0.7;
        }
    </style>
<script>
    // Smart refresh logic
    setInterval(function(){
        var messageInput = document.getElementsByName("message")[0];
        
        // Only refresh if the user hasn't started typing anything
        // and if the input field isn't currently focused
        if (messageInput.value.trim() === "" && document.activeElement !== messageInput) {
            location.reload();
        }
    }, 10000); // Increased to 10 seconds for better typing flow

    // Auto-scroll to the bottom of the chat window on load
    window.onload = function() {
        var objDiv = document.getElementById("chatWindow");
        if (objDiv) {
            objDiv.scrollTop = objDiv.scrollHeight;
        }
    };
</script>
</head>
<body>

<div class="container">
    <div class="col-md-8 col-md-offset-2" style="margin-top:50px; background:#fff; padding:30px; border-radius:12px; box-shadow:0 10px 30px rgba(0,0,0,0.1);">
        <h4 style="color:#00A4E4; font-family:'Viga'; margin-bottom:20px;">Live Consultation Chat</h4>
        
        <div class="chat-box" id="chatWindow">
            <%
                try {
                    // Database connection using scet/scet [cite: 95]
                    Class.forName("org.apache.derby.jdbc.ClientDriver");
                    Connection con = DriverManager.getConnection("jdbc:derby://localhost:1527/CureConnect_DB", "scet", "scet");
                    
                    // Fetch all messages for this consultation in chronological order
                    String query = "SELECT SENDER_TYPE, MESSAGE_TEXT, SENT_AT FROM CONSULTATION_CHATS WHERE CONSULT_ID = ? ORDER BY SENT_AT ASC";
                    PreparedStatement ps = con.prepareStatement(query);
                    ps.setInt(1, consultId);
                    ResultSet rs = ps.executeQuery();

                    boolean messagesFound = false;
                    while(rs.next()) {
                        messagesFound = true;
                        String senderType = rs.getString("SENDER_TYPE");
                        String messageText = rs.getString("MESSAGE_TEXT");
                        Timestamp sentAt = rs.getTimestamp("SENT_AT");
                        
                        // Apply CSS class based on sender 
                        String cssClass = senderType.equals("PATIENT") ? "msg-patient" : "msg-doctor";
            %>
                        <div class="msg <%= cssClass %>">
                            <%= messageText %>
                            <span class="timestamp"><%= sentAt %></span>
                        </div>
            <%
                    }
                    if(!messagesFound) {
                        out.println("<p class='text-center' style='color:#777;'>Payment confirmed. Please wait for the doctor to join...</p>");
                    }
                    con.close();
                } catch(Exception e) {
                    out.println("Error loading chat: " + e.getMessage());
                }
            %>
        </div>
        <div class="text-right" style="margin-bottom: 10px;">
            <a href="EndConsultationAction.jsp?userType=PATIENT" 
               class="btn btn-danger" 
               onclick="return confirm('Are you sure you want to end this consultation?')"
               style="background: #ff4b2b; border: none; font-size: 12px; font-weight: 700;">
               EXIT CONSULTATION
            </a>
        </div>
        <form action="SendMessageAction.jsp" method="post" style="margin-top:20px;">
            <div class="input-group">
                <input type="text" name="message" class="form-control" placeholder="Describe your symptoms or ask a question..." required autofocus>
                <span class="input-group-btn">
                    <button class="btn btn-primary" type="submit" style="background:#00A4E4; border:none; padding: 6px 20px;">Send</button>
                </span>
            </div>
        </form>
        
        <div class="text-center" style="margin-top:15px;">
            <a href="PatientDashboard.jsp" style="color:#777; font-size:12px;">Back to Dashboard</a>
        </div>
    </div>
</div>

</body>
</html>
<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    Integer consultId = (Integer) session.getAttribute("currentConsultId");
    String patientName = (String) session.getAttribute("chattingWithPatientName");
    
    if (consultId == null) {
        response.sendRedirect("DoctorChatList.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Consultation Room | CureConnect</title>
    <link href="css/bootstrap.css" rel="stylesheet" type="text/css" />
    <link href="css/style.css" rel="stylesheet" type="text/css" />
    <style>
        body { background: #f4f7f9; }
        .chat-container { background: #fff; padding: 30px; border-radius: 12px; box-shadow: 0 10px 30px rgba(0,0,0,0.1); margin-top: 50px; }
        .chat-box { height: 450px; overflow-y: scroll; border: 1px solid #eee; padding: 20px; background: #fafafa; border-radius: 8px; display: flex; flex-direction: column; }
        .msg { margin-bottom: 15px; padding: 12px 18px; border-radius: 15px; max-width: 75%; font-size: 14px; line-height: 1.6; }
        .msg-doctor { background: #00A4E4; color: white; align-self: flex-end; border-bottom-right-radius: 2px; }
        .msg-patient { background: #e4e6eb; color: #333; align-self: flex-start; border-bottom-left-radius: 2px; }
        .btn-send { background: #00A4E4; color: #fff; border: none; padding: 10px 25px; font-weight: 700; }
        .btn-send:hover { background: #FDA30E; }
    </style>
    <script>
        // Smart refresh logic for the Doctor
        setInterval(function(){
            var messageInput = document.getElementsByName("message")[0];

            // Only reload if the doctor isn't typing and the field isn't focused
            if (messageInput.value.trim() === "" && document.activeElement !== messageInput) {
                location.reload();
            }
        }, 10000); // Increased to 10 seconds for better clinical workflow

        // Auto-scroll to the bottom of the clinical chat on load
        window.onload = function() {
            var objDiv = document.querySelector(".chat-box");
            if (objDiv) {
                objDiv.scrollTop = objDiv.scrollHeight;
            }
        };
    </script>
</head>
<body>
<div class="header-bottom ">
		<div class="container">
			<nav class="navbar navbar-default">
				<!-- Brand and toggle get grouped for better mobile display -->
				<div class="navbar-header">
				  <button type="button" class="navbar-toggle collapsed" data-toggle="collapse" data-target="#bs-example-navbar-collapse-1">
					<span class="sr-only">Toggle navigation</span>
					<span class="icon-bar"></span>
					<span class="icon-bar"></span>
					<span class="icon-bar"></span>
				  </button>
					<div class="logo grid">
						<div class="grid__item color-3">
							<h1><a class="link link--nukun" href="index.html"><i></i>CURE<span>Connect</span></a></h1>
						</div>
					</div>
				</div>

				<!-- Collect the nav links, forms, and other content for toggling -->
				<div class="collapse navbar-collapse nav-wil" id="bs-example-navbar-collapse-1">
					<nav class="menu menu--horatio">
                                                <ul class="nav navbar-nav menu__list">
                                                    <li class="menu__item"><a href="ViewPastChats.jsp" class="menu__link">Previous Chats</a></li>
						</ul>
						<ul class="nav navbar-nav menu__list">
                                                    <li class="menu__item"><a href="Logout.jsp" class="menu__link">Logout</a></li>
						</ul>
					</nav>
				</div>
			</nav>
		</div>
	</div>
<div class="container">
    <div class="col-md-8 col-md-offset-2 chat-container">
        <div class="row" style="margin-bottom: 20px;">
            <div class="col-xs-8">
                <h3 style="color:#00A4E4; font-family:'Viga'; margin:0;">Patient: <%= patientName %></h3>
            </div>
            <div class="col-xs-4 text-right">
                <a href="EndConsultationAction.jsp?userType=DOCTOR" 
                   class="btn btn-warning" 
                   onclick="return confirm('Complete this session and return to list?')"
                   style="background: #FDA30E; border: none; font-weight: 700;">
                   CLOSE CASE
                </a>
            </div>
        </div>
        
        <div class="chat-box">
            <%
                try {
                    Class.forName("org.apache.derby.jdbc.ClientDriver");
                    Connection con = DriverManager.getConnection("jdbc:derby://localhost:1527/CureConnect_DB", "scet", "scet");
                    PreparedStatement ps = con.prepareStatement("SELECT * FROM CONSULTATION_CHATS WHERE CONSULT_ID=? ORDER BY SENT_AT ASC");
                    ps.setInt(1, consultId);
                    ResultSet rs = ps.executeQuery();
                    while(rs.next()) {
                        String type = rs.getString("SENDER_TYPE");
                        String cssClass = type.equals("DOCTOR") ? "msg-doctor" : "msg-patient";
            %>
                <div class="msg <%= cssClass %>">
                    <%= rs.getString("MESSAGE_TEXT") %>
                    <div style="font-size:10px; opacity:0.7; margin-top:5px; text-align:right;">
                        <%= rs.getTimestamp("SENT_AT") %>
                    </div>
                </div>
            <%
                    }
                    con.close();
                } catch(Exception e) { out.println(e); }
            %>
        </div>

        <form action="DoctorSendMessageAction.jsp" method="post" style="margin-top:20px;">
            <div class="input-group">
                <input type="text" name="message" class="form-control" placeholder="Type your medical advice..." required>
                <span class="input-group-btn">
                    <button class="btn btn-primary btn-send" type="submit">SEND REPLY</button>
                </span>
            </div>
        </form>
        <div class="text-center" style="margin-top:15px;">
            <a href="DoctorChatList.jsp" style="color:#777; font-size:12px;">Back to Consultation List</a>
        </div>
    </div>
</div>
</body>
</html>
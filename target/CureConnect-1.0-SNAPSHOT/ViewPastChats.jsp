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
    <title>Chat Archive | CureConnect</title>
    <link href="css/bootstrap.css" rel="stylesheet" type="text/css" />
    <link href="css/style.css" rel="stylesheet" type="text/css" />
    <link href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css" rel="stylesheet">
    <link href='http://fonts.googleapis.com/css?family=Viga' rel='stylesheet' type='text/css'>
    
    <style>
        body { background: #f0f4f8; font-family: 'Open Sans', sans-serif; }
        .archive-header { background: #00A4E4; color: white; padding: 40px 0; margin-bottom: 30px; box-shadow: 0 4px 12px rgba(0,0,0,0.1); }
        
        /* List Styling */
        .chat-card { 
            background: white; border-radius: 12px; padding: 20px; margin-bottom: 15px;
            border-left: 5px solid #00A4E4; transition: all 0.3s ease;
            display: flex; justify-content: space-between; align-items: center;
            box-shadow: 0 2px 5px rgba(0,0,0,0.05);
        }
        .chat-card:hover { transform: translateY(-3px); box-shadow: 0 8px 25px rgba(0,0,0,0.1); border-left-color: #FDA30E; }
        
        /* Popup/Modal Styling */
        .modal-content { border-radius: 15px; border: none; overflow: hidden; }
        .modal-header { background: #00A4E4; color: white; font-family: 'Viga'; }
        .chat-history-container { 
            height: 400px; overflow-y: auto; padding: 20px; background: #f9f9f9;
            display: flex; flex-direction: column; 
        }
        .msg { margin-bottom: 10px; padding: 12px; border-radius: 15px; max-width: 80%; font-size: 13px; }
        .msg-DOCTOR { background: #00A4E4; color: white; align-self: flex-end; border-bottom-right-radius: 2px; }
        .msg-PATIENT { background: #e4e6eb; color: #333; align-self: flex-start; border-bottom-left-radius: 2px; }
        
        .btn-view { background: #00A4E4; color: white; border-radius: 20px; padding: 6px 20px; font-weight: 700; transition: 0.3s; }
        .btn-view:hover { background: #FDA30E; color: white; transform: scale(1.05); }
    </style>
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
                                                    <li class="menu__item"><a href="DoctorDashboard.jsp" class="menu__link">Dashboard</a></li>
						</ul>
                                                <ul class="nav navbar-nav menu__list">
                                                    <li class="menu__item"><a href="DoctorChatList.jsp" class="menu__link">Active Chats</a></li>
						</ul>
						<ul class="nav navbar-nav menu__list">
                                                    <li class="menu__item"><a href="Logout.jsp" class="menu__link">Logout</a></li>
						</ul>
					</nav>
				</div>
			</nav>
		</div>
	</div>
<div class="archive-header text-center animate__animated animate__fadeInDown">
    <h2 style="font-family: 'Viga';">Consultation Archive</h2>
    <p>Review and audit previous patient interactions</p>
</div>

<div class="container">
    <div class="row">
        <div class="col-md-10 col-md-offset-1">
            <div class="text-right" style="margin-bottom: 20px;">
                <a href="DoctorChatList.jsp" class="btn btn-default">← Back to Active Chats</a>
            </div>

            <%
                try {
                    Class.forName("org.apache.derby.jdbc.ClientDriver");
                    Connection con = DriverManager.getConnection("jdbc:derby://localhost:1527/CureConnect_DB", "scet", "scet");
                    
                    // Fetch only CLOSED chats for this specific doctor [cite: 69, 70]
                    String sql = "SELECT C.CONSULT_ID, P.FULLNAME, C.CONSULT_DATE " +
                                 "FROM ONLINE_CONSULTATIONS C " +
                                 "JOIN PATIENT_HEALTH_DETAILS P ON C.PATIENT_PHONE = P.PHONE " +
                                 "WHERE C.DOCTOR_ID = ? AND C.PAYMENT_STATUS = 'CLOSED' " +
                                 "ORDER BY C.CONSULT_DATE DESC";
                    
                    PreparedStatement ps = con.prepareStatement(sql);
                    ps.setString(1, doctorId);
                    ResultSet rs = ps.executeQuery();

                    int delay = 0;
                    while(rs.next()) {
            %>
                <div class="chat-card animate__animated animate__fadeInUp" style="animation-delay: <%= (delay * 0.1) %>s">
                    <div>
                        <h4 style="margin:0; font-weight:700; color:#2c3e50;"><%= rs.getString("FULLNAME") %></h4>
                        <small class="text-muted">Session ID: #<%= rs.getInt("CONSULT_ID") %> | Date: <%= rs.getTimestamp("CONSULT_DATE") %></small>
                    </div>
                    <button class="btn btn-view" onclick="loadChat(<%= rs.getInt("CONSULT_ID") %>, '<%= rs.getString("FULLNAME") %>')">
                        VIEW TRANSCRIPT
                    </button>
                </div>
            <%
                        delay++;
                    }
                    con.close();
                } catch(Exception e) { out.println(e); }
            %>
        </div>
    </div>
</div>

<div class="modal fade" id="chatModal" tabindex="-1" role="dialog">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <div class="modal-header">
                <button type="button" class="close" data-dismiss="modal" style="color:white;">&times;</button>
                <h4 class="modal-title" id="modalTitle">Chat History</h4>
            </div>
            <div class="modal-body" style="padding:0;">
                <div class="chat-history-container" id="chatContent">
                    </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-dismiss="modal">Close Archive</button>
            </div>
        </div>
    </div>
</div>

<script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>
<script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/js/bootstrap.min.js"></script>

<script>
function loadChat(id, name) {
    document.getElementById("modalTitle").innerText = "Transcript: " + name;
    document.getElementById("chatContent").innerHTML = "<div class='text-center' style='margin-top:100px;'>Loading historical messages...</div>";
    $('#chatModal').modal('show');

    // Use AJAX to fetch messages from a separate helper file
    $.get("GetChatJSON.jsp?id=" + id, function(data) {
        document.getElementById("chatContent").innerHTML = data;
    });
}
</script>
</body>
</html>
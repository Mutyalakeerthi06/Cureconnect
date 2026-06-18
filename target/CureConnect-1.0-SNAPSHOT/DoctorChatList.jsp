<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // Session Validation: Ensure the doctor is logged in [cite: 12, 13]
    String doctorId = (String) session.getAttribute("doctorid");
    if (doctorId == null) {
        out.println("<script>alert('Please login as doctor'); window.location.href='doctor_login.html';</script>");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Patient Consultations | CureConnect</title>
    <link href="css/bootstrap.css" rel="stylesheet" type="text/css" />
    <link href="css/style.css" rel="stylesheet" type="text/css" />
    <link href='http://fonts.googleapis.com/css?family=Viga' rel='stylesheet' type='text/css'>
    
    <style>
        body { background: #f4f7f9; font-family: 'Open Sans', sans-serif; }
        .list-card { 
            background: #fff; 
            padding: 30px; 
            border-radius: 12px; 
            box-shadow: 0 10px 30px rgba(0,0,0,0.05); 
            margin-top: 40px; 
            border-top: 5px solid #00A4E4; /* Primary Site Blue [cite: 43] */
        }
        .consult-item { 
            background: #fcfdfe; 
            padding: 20px; 
            border-radius: 8px; 
            margin-bottom: 15px; 
            border: 1px solid #e0e6ed;
            transition: 0.3s all;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }
        .consult-item:hover { 
            border-color: #00A4E4; 
            transform: translateX(10px); 
            box-shadow: 0 5px 15px rgba(0,164,228,0.1); 
        }
        .patient-info h4 { 
            color: #253b50; 
            font-family: 'Viga', sans-serif; 
            margin: 0 0 5px 0; 
        }
        .patient-info p { margin: 0; color: #777; font-size: 13px; }
        .status-tag { 
            background: #e1f5fe; 
            color: #00A4E4; 
            padding: 4px 12px; 
            border-radius: 20px; 
            font-size: 11px; 
            font-weight: 700; 
            text-transform: uppercase; 
        }
        .btn-enter { 
            background: #00A4E4; 
            color: #fff; 
            border: none; 
            padding: 10px 25px; 
            border-radius: 6px; 
            font-weight: 700; 
            transition: 0.5s; 
        }
        .btn-enter:hover { background: #FDA30E; color: #fff; } /* Accent Orange [cite: 55] */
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
    <div class="col-md-10 col-md-offset-1 list-card wow fadeIn animated">
        <h3 style="color:#00A4E4; font-family:'Viga';">Active Online Consultations</h3>
        <div class="strip" style="background:#00A4E4; width:60px; height:3px; margin: 10px 0 30px 0;"></div>
        
        <%
            try {
                // Database connection using scet credentials [cite: 95]
                Class.forName("org.apache.derby.jdbc.ClientDriver");
                Connection con = DriverManager.getConnection("jdbc:derby://localhost:1527/CureConnect_DB", "scet", "scet");
                
                // SQL Join to get Patient Name from health details
                // Updated SQL to exclude 'CLOSED' cases
                String query = "SELECT C.CONSULT_ID, C.PATIENT_PHONE, C.CONSULT_DATE, P.FULLNAME " +
                               "FROM ONLINE_CONSULTATIONS C " +
                               "JOIN PATIENT_HEALTH_DETAILS P ON C.PATIENT_PHONE = P.PHONE " +
                               "WHERE C.DOCTOR_ID = ? AND C.PAYMENT_STATUS = 'PAID' " + 
                               "ORDER BY C.CONSULT_DATE DESC";
                
                PreparedStatement ps = con.prepareStatement(query);
                ps.setString(1, doctorId);
                ResultSet rs = ps.executeQuery();

                boolean hasRecords = false;
                while(rs.next()) {
                    hasRecords = true;
                    int consultId = rs.getInt("CONSULT_ID");
                    String pName = rs.getString("FULLNAME");
                    String pPhone = rs.getString("PATIENT_PHONE");
        %>
            <div class="consult-item">
                <div class="patient-info">
                    <span class="status-tag">Paid Consultation</span>
                    <h4><%= pName %></h4>
                    <p>Phone: <%= pPhone %> | Date: <%= rs.getTimestamp("CONSULT_DATE") %></p>
                </div>
                <div>
                    <form action="SetDoctorChatSession.jsp" method="post">
                        <input type="hidden" name="consultId" value="<%= consultId %>">
                        <input type="hidden" name="patientName" value="<%= pName %>">
                        <button type="submit" class="btn-enter">OPEN CHAT ROOM</button>
                    </form>
                </div>
            </div>
        <%
                }
                if(!hasRecords) {
                    out.println("<div class='text-center' style='padding:40px;'><p style='color:#777;'>No active consultation requests found.</p></div>");
                }
                con.close();
            } catch (Exception e) {
                out.println("<div class='alert alert-danger'>Database Error: " + e.getMessage() + "</div>");
            }
        %>
        
        <div class="text-center" style="margin-top:20px;">
            <a href="DoctorDashboard.jsp" style="color:#00A4E4; font-weight:700;">&larr; Back to Dashboard</a>
        </div>
    </div>
</div>

<script src="js/wow.min.js"></script>
<script>new WOW().init();</script>
</body>
</html>
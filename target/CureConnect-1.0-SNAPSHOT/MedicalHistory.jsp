<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String phone = (String) session.getAttribute("phone");
    if (phone == null) {
        out.println("<script>alert('Please login first'); window.location.href='index.html';</script>");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
<title>Medical Journey | CureConnect</title>
<meta name="viewport" content="width=device-width, initial-scale=1">
<link href="css/bootstrap.css" rel="stylesheet" type="text/css" />
<link href="css/style.css" rel="stylesheet" type="text/css" />
<link href="css/animate.css" rel="stylesheet" type="text/css" />
<link href='http://fonts.googleapis.com/css?family=Open+Sans:400,600,700' rel='stylesheet' type='text/css'>
<link href='http://fonts.googleapis.com/css?family=Viga' rel='stylesheet' type='text/css'>
<style>
    body { background: #f0f4f8; font-family: 'Open Sans', sans-serif; }
    
    /* Timeline Container */
    .timeline-container {
        position: relative;
        padding: 40px 0;
        max-width: 900px;
        margin: 0 auto;
    }
    
    /* Vertical Line */
    .timeline-container::before {
        content: '';
        position: absolute;
        top: 0;
        left: 31px;
        height: 100%;
        width: 4px;
        background: #00A4E4; /* Primary Site Blue */
        border-radius: 2px;
    }

    /* Timeline Item */
    .timeline-item {
        position: relative;
        margin-bottom: 50px;
        padding-left: 80px;
    }

    /* Date Circle */
    .timeline-dot {
        position: absolute;
        left: 0;
        top: 0;
        width: 65px;
        height: 65px;
        background: #fff;
        border: 4px solid #FDA30E; /* Accent Orange */
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        z-index: 10;
        text-align: center;
        box-shadow: 0 4px 10px rgba(0,0,0,0.1);
    }
    
    .timeline-dot span {
        font-size: 11px;
        font-weight: 700;
        color: #333;
        line-height: 1.2;
    }

    /* Content Card */
    .timeline-content {
        background: #fff;
        padding: 25px;
        border-radius: 12px;
        box-shadow: 0 10px 25px rgba(0,0,0,0.05);
        position: relative;
        transition: transform 0.3s ease;
    }

    .timeline-content:hover {
        transform: translateY(-5px);
        box-shadow: 0 15px 35px rgba(0,164,228,0.15);
    }

    /* Header Styling */
    .timeline-content h3 {
        color: #00A4E4; /* Primary Site Blue */
        font-family: 'Viga', sans-serif; /* */
        margin-bottom: 15px;
        font-size: 20px;
    }

    .meta-info {
        display: flex;
        gap: 20px;
        margin-bottom: 15px;
        border-bottom: 1px solid #f0f0f0;
        padding-bottom: 10px;
    }

    .meta-info span {
        font-size: 13px;
        color: #777;
    }

    .meta-info i { color: #FDA30E; margin-right: 5px; }

    /* Medical Details Grid */
    .med-details {
        display: grid;
        grid-template-columns: 1fr 1fr;
        gap: 15px;
    }

    .med-item {
        background: #f9fbff;
        padding: 12px;
        border-radius: 8px;
        border-left: 3px solid #00A4E4;
    }

    .med-item label {
        font-weight: 700;
        color: #253b50; /* Dark Blue */
        font-size: 12px;
        text-transform: uppercase;
        display: block;
        margin-bottom: 4px;
    }

    .med-item p { font-size: 14px; color: #555; margin: 0; }

    .medicine-box {
        margin-top: 15px;
        background: #fff3e0;
        padding: 15px;
        border-radius: 8px;
        border: 1px dashed #FDA30E;
    }

    .medicine-box h5 { color: #e65100; font-size: 14px; margin-bottom: 5px; font-weight: 700; }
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
                                                <li class="menu__item"><a href="Logout.jsp" class="menu__link">Logout</a></li>
                                            </ul>
                                            <ul class="nav navbar-nav menu__list">
                                                <li class="menu__item"><a href="PatientDashboard.jsp" class="menu__link">Dashboard</a></li>
                                            </ul>
                                            <ul class="nav navbar-nav menu__list">
                                                <li class="menu__item"><a href="ConsultDoctor.jsp" class="menu__link">Consult Online Doctor</a></li>
                                            </ul>
                                            <ul class="nav navbar-nav menu__list">
                                                <li class="menu__item"><a href="PatientProfile.jsp" class="menu__link">My Profile</a></li>
                                            </ul>

					</nav>
				</div>
			</nav>
		</div>
	</div>

<div class="container">
    <div class="text-center" style="margin-top: 50px;">
        <h2 class="tittle" style="color: #00A4E4;">Your Health Journey</h2>
        <div class="strip" style="margin: 0 auto; background: #00A4E4; width: 80px;"></div>
        <p style="margin-top: 15px; color: #777;">A lifetime of care, organized chronologically.</p>
    </div>

    <div class="timeline-container">
    <%
        try {
            Class.forName("org.apache.derby.jdbc.ClientDriver");
            Connection con = DriverManager.getConnection("jdbc:derby://localhost:1527/CureConnect_DB", "scet", "scet"); 
            Statement st = con.createStatement();
            ResultSet rs = st.executeQuery("SELECT * FROM MEDICAL_HISTORY WHERE PATIENT_PHONE='" + phone + "' ORDER BY VISIT_DATE DESC");
            
            while(rs.next()) {
                String fullDate = rs.getString("VISIT_DATE"); // Format: YYYY-MM-DD
                String year = fullDate.substring(0,4);
                String dayMonth = fullDate.substring(5);
    %>
        <div class="timeline-item wow fadeInLeft animated">
            <div class="timeline-dot">
                <span><%=dayMonth%><br><strong><%=year%></strong></span>
            </div>
            <div class="timeline-content">
                <div class="meta-info">
                    <span><i>📍</i> <%= rs.getString("LOCATION") %></span>
                    <span><i>👨‍⚕️</i> Doctor ID: <%= rs.getString("DOCTOR_ID") %></span>
                </div>
                <h3><%= rs.getString("REASON_FOR_VISIT") %></h3>
                
                <div class="med-details">
                    <div class="med-item">
                        <label>Symptoms</label>
                        <p><%= rs.getString("SYMPTOMS") %></p>
                    </div>
                    <div class="med-item">
                        <label>Tests & Results</label>
                        <p><%= rs.getString("TESTS_PRESCRIBED") %>: <strong><%= rs.getString("TEST_RESULTS") %></strong></p>
                    </div>
                </div>

                <div class="medicine-box">
                    <h5>💊 Prescribed Medication</h5>
                    <p style="margin:0; font-size: 14px; color: #333;"><%= rs.getString("MEDICINES_GIVEN") %></p>
                </div>
                <div class="medicine-box">
                    <h5>🩹 Surgeries & Notes</h5>
                    <p style="margin:0; font-size: 14px; color: #333;"><%= rs.getString("SURGERIES") %></p>
                </div>
            </div>
        </div>
    <% 
            }
            con.close();
        } catch(Exception e) { out.println(e); }
    %>
    </div>
</div>

<script src="js/jquery-2.1.4.min.js"></script>
<script src="js/wow.min.js"></script>
<script>new WOW().init();</script>
</body>
</html>
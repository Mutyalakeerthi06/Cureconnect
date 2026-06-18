<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String phone = (String) session.getAttribute("phone");
    if (phone == null) {
        out.println("<script>alert('Please login first'); window.location.href='index.html';</script>");
        return;
    }

    // Initialize all variables to prevent null display issues
    String fullname="", dob="", gender="", height="", weight="", blood="", vacc="", allergy="", surgery="", disability="", eName="", ePhone="";
    
    try {
        Class.forName("org.apache.derby.jdbc.ClientDriver");
        Connection con = DriverManager.getConnection("jdbc:derby://localhost:1527/CureConnect_DB", "scet", "scet");
        PreparedStatement ps = con.prepareStatement("SELECT * FROM PATIENT_HEALTH_DETAILS WHERE PHONE=?");
        ps.setString(1, phone);
        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            gender = rs.getString(2);
            height = rs.getString(3);
            weight = rs.getString(4);
            blood = rs.getString(5);
            vacc = rs.getString(6);
            allergy = rs.getString(7);
            surgery = rs.getString(8);
            disability = rs.getString(9);
            eName = rs.getString(10);
            ePhone = rs.getString(11);
            fullname = rs.getString(12);
            dob = rs.getString(13);
        }
        con.close();
    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>
<!DOCTYPE html>
<html>
<head>
<title>Full Health Profile | CureConnect</title>
<meta name="viewport" content="width=device-width, initial-scale=1">
<link href="css/bootstrap.css" rel="stylesheet" type="text/css" />
<link href="css/style.css" rel="stylesheet" type="text/css" />
<link href="css/animate.css" rel="stylesheet" type="text/css" />
<link href='http://fonts.googleapis.com/css?family=Open+Sans:400,600,700' rel='stylesheet' type='text/css'>
<style>
    body { background: #f4f7f9; font-family: 'Open Sans', sans-serif; }
    
    .profile-card {
        background: #ffffff;
        padding: 40px;
        border-radius: 10px;
        box-shadow: 0px 10px 30px rgba(0,0,0,0.1);
        margin-top: 30px;
        margin-bottom: 50px;
    }
    
    .profile-card h3 { color: #00A4E4; font-weight: 700; margin-bottom: 5px; }
    
    /* Using the Site's Primary Blue for Section Headers */
    .section-head { 
        color: #00A4E4; 
        font-weight: 700; 
        margin-top: 25px; 
        text-transform: uppercase; 
        font-size: 15px; 
        letter-spacing: 1px; 
        font-family: 'Viga', sans-serif;
    }
    
    /* Site Blue for the Accent Strip */
    .strip { background: #00A4E4; width: 60px; height: 3px; margin-bottom: 20px; }
    
    label { color: #666; font-weight: 600; margin-top: 12px; display: block; font-size: 13px; }
    
    input[type="text"] {
        width: 100%;
        padding: 10px;
        margin-top: 5px;
        border: 1px solid #e0e0e0;
        border-radius: 4px;
        color: #333;
    }
    
    /* Using the Site's Primary Blue for the Button */
    .btn-update {
        background: #00A4E4;
        color: white;
        border: none;
        padding: 15px;
        font-weight: 700;
        border-radius: 5px;
        width: 100%;
        margin-top: 30px;
        font-size: 18px;
        letter-spacing: 1px;
        transition: 0.5s all;
    }
    
    .btn-update:hover {
        background: #FDA30E; /* Hover matches the orange accent from index.html */
    }
    
    input[readonly] { background: #f5f5f5; color: #999; cursor: not-allowed; }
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
                                                <li class="menu__item"><a href="MedicalHistory.jsp" class="menu__link">Medical History</a></li>
                                            </ul>

					</nav>
				</div>
			</nav>
		</div>
	</div>

<div class="container">
    <div class="row">
        <div class="col-md-10 col-md-offset-1 profile-card wow fadeIn animated">
            <h3>Medical Identity & Vitals</h3>
            <div class="strip"></div>
            
            <form action="UpdateHealthAction.jsp" method="post">
                <div class="row">
                    <div class="col-md-4">
                        <label>Full Name</label>
                        <input type="text" name="fullname" value="<%=fullname%>" required="">
                        <label>Date of Birth</label>
                        <input type="text" name="dob" value="<%=dob%>" required="">
                        <label>Phone (ID)</label>
                        <input type="text" name="phone" value="<%=phone%>" readonly>
                    </div>
                    <div class="col-md-4">
                        <label>Gender</label>
                        <input type="text" name="gender" value="<%=gender%>" required="">
                        <label>Height (cm)</label>
                        <input type="text" name="height" value="<%=height%>" required="">
                        <label>Weight (kg)</label>
                        <input type="text" name="weight" value="<%=weight%>" required="">
                    </div>
                    <div class="col-md-4">
                        <label>Blood Group</label>
                        <input type="text" name="bloodgroup" value="<%=blood%>" required="">
                        <label>Physically Challenged?</label>
                        <input type="text" name="disability" value="<%=disability%>" required="">
                    </div>
                </div>

                <h4 class="section-head">Clinical History</h4>
                <div class="row">
                    <div class="col-md-6">
                        <label>Vaccinations Record</label>
                        <input type="text" name="vaccinations" value="<%=vacc%>" required="">
                        <label>Allergies List</label>
                        <input type="text" name="allergies" value="<%=allergy%>" required="">
                    </div>
                    <div class="col-md-6">
                        <label>Past Surgeries</label>
                        <input type="text" name="surgeries" value="<%=surgery%>" required="">
                    </div>
                </div>

                <h4 class="section-head">Emergency Contact Information</h4>
                <div class="row">
                    <div class="col-md-6">
                        <label>Emergency Contact Name</label>
                        <input type="text" name="emergency_name" value="<%=eName%>" required="">
                    </div>
                    <div class="col-md-6">
                        <label>Emergency Contact Phone</label>
                        <input type="text" name="emergency_phone" value="<%=ePhone%>" required="">
                    </div>
                </div>

                <input type="submit" value="COMMIT ALL CHANGES" class="btn-update">
            </form>
        </div>
    </div>
</div>

<script src="js/jquery-2.1.4.min.js"></script>
<script src="js/wow.min.js"></script>
<script>new WOW().init();</script>
</body>
</html>
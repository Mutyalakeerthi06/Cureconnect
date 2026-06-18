<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // Session Validation: Check if the user is logged in
    String phone = (String) session.getAttribute("phone");
    if (phone == null) {
        // If no session exists, redirect to login page with an alert
        out.println("<script>alert('Please login first'); window.location.href='index.html';</script>");
        return; // Stop further execution of the page
    }
%>
<!DOCTYPE html>
<html>

<!-- Mirrored from p.w3layouts.com/demos/may-2016/13-05-2016/infirmary/web/index.html by HTTrack Website Copier/3.x [XR&CO'2014], Mon, 19 Jan 2026 17:26:23 GMT -->
<head>
<title>CureConnect</title>
<!-- for-mobile-apps -->
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<meta name="keywords" content="Infirmary Responsive web template, Bootstrap Web Templates, Flat Web Templates, Android Compatible web template, 
Smartphone Compatible web template, free webdesigns for Nokia, Samsung, LG, SonyEricsson, Motorola web design" />
<script type="application/x-javascript"> addEventListener("load", function() { setTimeout(hideURLbar, 0); }, false);
		function hideURLbar(){ window.scrollTo(0,1); } </script>
<!-- //for-mobile-apps -->
<link href="css/bootstrap.css" rel="stylesheet" type="text/css" media="all" />
<link rel="stylesheet" href="css/jquery-ui.css" />
<link href="css/popuo-box.css" rel="stylesheet" type="text/css" media="all"/>
<link href="css/style.css" rel="stylesheet" type="text/css" media="all" />
<!-- js -->
<script type="text/javascript" src="js/jquery-2.1.4.min.js"></script>
<script type="text/javascript" src="js/numscroller-1.0.js"></script>

<!-- //js -->


<!-- fonts -->
<link href='http://fonts.googleapis.com/css?family=Open+Sans:300italic,400italic,600italic,700italic,800italic,400,300,600,700,800' rel='stylesheet' type='text/css'>
<link href='http://fonts.googleapis.com/css?family=Viga' rel='stylesheet' type='text/css'>

	<!-- start-smoth-scrolling -->
		<script type="text/javascript" src="js/move-top.js"></script>
		<script type="text/javascript" src="js/easing.js"></script>
		<script type="text/javascript">
			jQuery(document).ready(function($) {
				$(".scroll").click(function(event){		
					event.preventDefault();
					$('html,body').animate({scrollTop:$(this.hash).offset().top},1000);
				});
			});
		</script>
	<!-- start-smoth-scrolling -->

<!--start-date-piker-->
	<script src="js/jquery-ui.js"></script>
		<script>
			$(function() {
				$( "#datepicker,#datepicker1" ).datepicker();
			});
		</script>
<!--/End-date-piker-->
	<script src="js/responsiveslides.min.js"></script>
			<!--animate-->
<link href="css/animate.css" rel="stylesheet" type="text/css" media="all">
<script src="js/wow.min.js"></script>
	<script>
		 new WOW().init();
	</script>
<!--//end-animate-->
</head>
<body>
<!-- header -->

<!-- //header -->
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
                                                <li class="menu__item"><a href="PatientProfile.jsp" class="menu__link">My Profile</a></li>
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

<!-- banner -->
<!-- capabilities -->
<%
try
{

Class.forName("org.apache.derby.jdbc.ClientDriver");
Connection con = DriverManager.getConnection("jdbc:derby://localhost:1527/CureConnect_DB","scet","scet");
Statement st = con.createStatement();
ResultSet rs= st.executeQuery("SELECT * FROM PATIENT_HEALTH_DETAILS WHERE PHONE='"+phone+"'");
while(rs.next()){ 
%>
<div class="capacity">
	<div class="container">
		<h3>Your Details</h3>
		<div class="col-md-3 capabil_grid1 wow fadeInDownBig animated animated text-center" data-wow-delay="0.4s">
			<div class="capil_text">
				<div class='numscroller numscroller-big-bottom' data-slno='1'  data-delay='.5' data-increment="100"><%=rs.getString(2)%></div>
				<p>Gender</p>	
			</div>
		</div>
		<div class="col-md-3 capabil_grid2 wow fadeInUpBig animated animated text-center" data-wow-delay="0.4s">
			<div class="capil_text">
				<div class='numscroller numscroller-big-bottom' data-slno='1'  data-delay='.5' data-increment="5"><%=rs.getString(3)%></div>
				<p>Height (cm)</p>	
			</div>
		</div>
		<div class="col-md-3 capabil_grid3 wow fadeInDownBig animated animated text-center" data-wow-delay="0.4s">
			<div class="capil_text">
				<div class='numscroller numscroller-big-bottom' data-slno='1'  data-delay='.5' data-increment="100"><%=rs.getString(4)%></div>				
				<p>Weight (KG)</p>
			</div>
		</div>
		<div class="col-md-3 capabil_grid4 wow fadeInUpBig animated animated text-center" data-wow-delay="0.4s">
			<div class="capil_text">
				<div class='numscroller numscroller-big-bottom' data-slno='1'  data-delay='.5' data-increment="1"><%=rs.getString(5)%></div>
				<p>Blood Group</p>
			</div>
		</div>
		<div class="clearfix"></div>
	</div>
</div>
<% 
} rs.close(); st.close(); con.close();   
}
catch(Exception e){}
%>
<!-- //capabilities -->
<!-- //banner -->
<!---728x90--->
<!-- content -->
<%
    boolean recordExists = false; // Flag to track if details are in DB
    try {
        Class.forName("org.apache.derby.jdbc.ClientDriver");
        Connection con = DriverManager.getConnection("jdbc:derby://localhost:1527/CureConnect_DB", "scet", "scet");
        Statement st = con.createStatement();
        
        // Check if the patient has already submitted health details
        ResultSet rsCheck = st.executeQuery("SELECT * FROM PATIENT_HEALTH_DETAILS WHERE PHONE='" + phone + "'");
        if (rsCheck.next()) {
            recordExists = true; // Record found, we will hide the form
        }
        rsCheck.close();
        st.close();
        con.close();
    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>

<% if (!recordExists) { %>
<div class="content">
    <div class="container">
        <div class="col-md-4 content_left wow flipInY" data-wow-duration="1.5s" data-wow-delay="0.2s">
            <div class="welcome">
                <h3>Patient Notes</h3>
                <ul>
                    <li><a href="#">Your data stays private</a></li>
                    <li><a href="#">Share OTP for access</a></li>
                    <li><a href="#">Doctors view with consent</a></li>
                    <li><a href="#">No details repeated manually</a></li>
                    <li><a href="#">Records stored securely</a></li>
                    <li><a href="#">Update health info anytime</a></li>
                    <li><a href="#">Respect for patient dignity</a></li>
                </ul>
            </div>
        </div>
        
        <form action="PatientHealthAction.jsp" method="post">
            <div id="book" class="col-md-4 content_middle wow flipInY" data-wow-duration="1.5s" data-wow-delay="0.3s">
                <h3>Fill Your Details</h3>
                <input type="text" name="fullname" placeholder="Full Name" required="">
                <input type="text" name="dob" placeholder="Date of Birth [DD-MM-YYYY]" required="">
                <input type="text" name="phone" value="<%=phone%>" readonly required="">
                <input type="text" name="gender" placeholder="Gender" required="">
                <input type="text" name="height" placeholder="Height (cm)" required="">
                <input type="text" name="weight" placeholder="Weight (KG)" required="">
                <input type="text" name="bloodgroup" placeholder="Blood Group" required="">
            </div>
            
            <div id="book" class="col-md-4 content_middle wow flipInY" data-wow-duration="1.5s" data-wow-delay="0.3s">
                <h3>Additional Info</h3>
                <input type="text" name="vaccinations" placeholder="Vaccinations List (NA if none)" required="">
                <input type="text" name="allergies" placeholder="Allergies List (NA if none)" required="">
                <input type="text" name="surgeries" placeholder="Surgeries List (NA if none)" required="">
                <input type="text" name="disability" placeholder="Physically Challenged (Yes/No)" required="">
                <input type="text" name="emergency_name" placeholder="Emergency Contact Name" required="">
                <input type="text" name="emergency_phone" placeholder="Emergency Contact Number" required="">
                <input type="submit" value="Submit">
            </div>
        </form>
        <div class="clearfix"></div>
    </div>
</div>
<% } else { %>
<div class="container text-center" style="margin-top:20px;">
    <p class="para" style="color:#00A4E4; font-weight:bold;">Your health profile is up to date. You can edit it via "My Profile".</p>
</div>
<% } %>
<!-- //content -->
<!---728x90--->
<!-- services -->

<!-- //services -->
<!---728x90--->
<!-- team -->

<!-- team -->
<!-- capabilities -->

<!-- //capabilities -->
<!-- contact -->

<!-- //contact -->
<!-- login -->

<!-- //login -->
<!-- login -->

<!-- //login -->
<script data-cfasync="false" src="../../../../../cdn-cgi/scripts/5c5dd728/cloudflare-static/email-decode.min.js"></script><script type="text/javascript" src="js/bootstrap-3.1.1.min.js"></script>
<script>(function(){function c(){var b=a.contentDocument||a.contentWindow.document;if(b){var d=b.createElement('script');d.innerHTML="window.__CF$cv$params={r:'9c08093d29cfa688',t:'MTc2ODg0MzU3NQ=='};var a=document.createElement('script');a.src='../../../../../cdn-cgi/challenge-platform/h/b/scripts/jsd/d251aa49a8a3/maind41d.js';document.getElementsByTagName('head')[0].appendChild(a);";b.getElementsByTagName('head')[0].appendChild(d)}}if(document.body){var a=document.createElement('iframe');a.height=1;a.width=1;a.style.position='absolute';a.style.top=0;a.style.left=0;a.style.border='none';a.style.visibility='hidden';document.body.appendChild(a);if('loading'!==document.readyState)c();else if(window.addEventListener)document.addEventListener('DOMContentLoaded',c);else{var e=document.onreadystatechange||function(){};document.onreadystatechange=function(b){e(b);'loading'!==document.readyState&&(document.onreadystatechange=e,c())}}}})();</script><script defer src="https://static.cloudflareinsights.com/beacon.min.js/vcd15cbe7772f49c399c6a5babf22c1241717689176015" integrity="sha512-ZpsOmlRQV6y907TI0dKBHq9Md29nnaEIPlkf84rnaERnq6zvWvPUqr2ft8M1aS28oN72PdrCzSjY4U6VaAw1EQ==" data-cf-beacon='{"version":"2024.11.0","token":"ec75ad4155f144c68847bd31482c9a15","r":1,"server_timing":{"name":{"cfCacheStatus":true,"cfEdge":true,"cfExtPri":true,"cfL4":true,"cfOrigin":true,"cfSpeedBrain":true},"location_startswith":null}}' crossorigin="anonymous"></script>
</body>

<!-- Mirrored from p.w3layouts.com/demos/may-2016/13-05-2016/infirmary/web/index.html by HTTrack Website Copier/3.x [XR&CO'2014], Mon, 19 Jan 2026 17:26:23 GMT -->
</html>



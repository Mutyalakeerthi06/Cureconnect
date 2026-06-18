<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // Session Validation: Check if a doctor is logged in
    String doctorid = (String) session.getAttribute("doctorid");
    if (doctorid == null) {
        // If no doctor session exists, redirect to login page
        out.println("<script>alert('Access Denied. Please Login as Doctor.'); window.location.href='doctor_login.html';</script>");
        return; 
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
<style>
    /* Clinical Form Container */
    .consult-card {
        background: #ffffff;
        padding: 40px;
        border-radius: 12px;
        box-shadow: 0 10px 30px rgba(0,0,0,0.1);
        margin-top: 40px;
        border-top: 5px solid #00A4E4; /* Primary Site Blue */
    }

    .consult-card h4 {
        color: #253b50; /* Darker professional blue */
        font-family: 'Viga', sans-serif;
        font-size: 24px;
        margin-bottom: 5px;
    }

    .form-section-label {
        color: #00A4E4; /* Primary Site Blue */
        font-weight: 700;
        font-size: 13px;
        text-transform: uppercase;
        letter-spacing: 1px;
        margin-top: 25px;
        display: block;
    }

    /* Input Field Styling */
    .clinical-input {
        width: 100%;
        padding: 12px 15px;
        margin-top: 8px;
        border: 1px solid #e0e6ed;
        border-radius: 6px;
        font-size: 14px;
        color: #333;
        background: #fcfdfe;
        transition: all 0.3s ease;
    }

    .clinical-input:focus {
        border-color: #00A4E4;
        background: #fff;
        box-shadow: 0 0 8px rgba(0, 164, 228, 0.1);
        outline: none;
    }

    /* Submit Button */
    .btn-push {
        background: #00A4E4; /* */
        color: #fff;
        border: none;
        padding: 15px 30px;
        font-size: 16px;
        font-weight: 700;
        border-radius: 6px;
        width: 100%;
        margin-top: 35px;
        letter-spacing: 1px;
        transition: 0.5s all; /* */
    }

    .btn-push:hover {
        background: #FDA30E; /* Accent Orange */
        transform: translateY(-2px);
    }
</style>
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
                                                    <li class="menu__item"><a href="DoctorChatRoom.jsp" class="menu__link">Online Chats</a></li>
						</ul>
						<ul class="nav navbar-nav menu__list">
                                                    <li class="menu__item"><a href="Logout.jsp" class="menu__link">Logout</a></li>
						</ul>
					</nav>
				</div>
			</nav>
		</div>
	</div>

<!-- banner -->

<!-- //banner -->
<!---728x90--->
<!-- content -->
<div class="content">
	<div class="container">
		<div class="col-md-4 content_right wow flipInY" data-wow-duration="1.5s" data-wow-delay="0.1s">
			<img class="img-responsive" src="images/pic1.jpg" alt=" " />
		</div>
		<div class="col-md-4 content_left wow flipInY" data-wow-duration="1.5s" data-wow-delay="0.2s">
			<div class="welcome">
				<h3>Doctor Notes</h3>
				<ul>
					<li><a href="#">Patient data confidential</a></li>
					<li><a href="#">Access only with consent</a></li>
					<li><a href="#">OTP verification required</a></li>
					<li><a href="#">No unauthorized sharing</a></li>
					<li><a href="#">Secure records management</a></li>
					<li><a href="#">Respect patient privacy</a></li>
					<li><a href="#">Follow medical guidelines</a></li>
				</ul>
			</div>
		</div>
		<div id="book" class="col-md-4 content_middle wow flipInY" data-wow-duration="1.5s" data-wow-delay="0.3s">
			<h3>Pull Patient Details</h3>
			<form action="DoctorExtractAction.jsp" method="post">
                                <input type="text" name="dob"  placeholder="Date of Birth [DD-MM-YYYY]"   required="">
				<input type="text" name="phone" placeholder="Phone Number"  required="">
                                <button type="button" onclick="sendOTP()">Send OTP</button><br><br>
                                <input type="text" name="otp" placeholder="OTP"  required="">
				<input type="submit" value="Extract">
			</form>
		</div>
		<div class="clearfix"></div>
	</div>
</div>
<%
    // Check if data has been successfully extracted in this session
    String extractedPhone = (String) session.getAttribute("extractedPhone");
    if (extractedPhone != null) {
%>
<div class="capacity" style="margin-top: 50px;" id="extracted-results">
    <div class="container">
        <h3 class="text-center">Extracted Record for: <%= session.getAttribute("extractedFullName") %></h3>
        <br>
        <div class="col-md-3 capabil_grid1 wow fadeInDownBig animated text-center">
            <div class="capil_text">
                <div class='numscroller numscroller-big-bottom'><%= session.getAttribute("extractedGender") %></div>
                <p>Gender</p>	
            </div>
        </div>
        <div class="col-md-3 capabil_grid2 wow fadeInUpBig animated text-center">
            <div class="capil_text">
                <div class='numscroller numscroller-big-bottom'><%= session.getAttribute("extractedHeight") %></div>
                <p>Height (cm)</p>	
            </div>
        </div>
        <div class="col-md-3 capabil_grid3 wow fadeInDownBig animated text-center">
            <div class="capil_text">
                <div class='numscroller numscroller-big-bottom'><%= session.getAttribute("extractedWeight") %></div>				
                <p>Weight (KG)</p>
            </div>
        </div>
        <div class="col-md-3 capabil_grid4 wow fadeInUpBig animated text-center">
            <div class="capil_text">
                <div class='numscroller numscroller-big-bottom'><%= session.getAttribute("extractedBlood") %></div>
                <p>Blood Group</p>
            </div>
        </div>
        <div class="clearfix"></div>
        
        <div class="row" style="margin-top: 30px; padding: 20px; background: #f4f7f6; border-left: 5px solid #337ab7; border-radius: 5px;">
            <div class="col-md-6">
                <h4>Medical Background</h4>
                <p><strong>Vaccinations:</strong> <%= session.getAttribute("extractedVaccines") %></p>
                <p><strong>Allergies:</strong> <%= session.getAttribute("extractedAllergies") %></p>
                <p><strong>Surgeries:</strong> <%= session.getAttribute("extractedSurgeries") %></p>
                <p><strong>Disability Status:</strong> <%= session.getAttribute("extractedDisability") %></p>
            </div>
            <div class="col-md-6">
                <h4>Emergency Contact</h4>
                <p><strong>Name:</strong> <%= session.getAttribute("extractedEmergName") %></p>
                <p><strong>Phone:</strong> <%= session.getAttribute("extractedEmergPhone") %></p>
            </div>
        </div>
        <div class="text-center" style="margin-top: 20px;">
             <a href="ClearConsultation.jsp" class="btn btn-warning">Finish Consultation</a>
        </div>
        <div class="text-center" style="margin-top: 15px;">
            <a href="DoctorEditPatient.jsp" class="btn btn-info" style="background:#00A4E4; border:none;">
                <i class="glyphicon glyphicon-edit"></i> Edit Patient Profile
            </a>
        </div>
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
            ResultSet rs = st.executeQuery("SELECT * FROM MEDICAL_HISTORY WHERE PATIENT_PHONE='" + extractedPhone + "' ORDER BY VISIT_DATE DESC");
            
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
            
            
            
            
<div class="consult-card wow fadeIn animated" data-wow-duration="1.5s">
    <h4>New Consultation Entry</h4>
    <div class="strip" style="background: #00A4E4; width: 60px; height: 3px; margin-top: 10px;"></div>
    
    <form action="PushMedicalRecordAction.jsp" method="post">
        <input type="hidden" name="patient_phone" value="<%= session.getAttribute("extractedPhone") %>">
        <input type="hidden" name="doctor_id" value="<%= session.getAttribute("doctorid") %>">
        
        <div class="row">
            <div class="col-md-6">
                <span class="form-section-label">Visit Logistics</span>
                <input type="text" name="location" class="clinical-input" placeholder="📍 Clinic/Hospital Location" required>
                <input type="text" name="reason" class="clinical-input" placeholder="📝 Main Reason for Visit" required>
                <input type="text" name="symptoms" class="clinical-input" placeholder="🤒 Patient Symptoms" required>
            </div>
            
            <div class="col-md-6">
                <span class="form-section-label">Clinical Outcomes</span>
                <input type="text" name="tests" class="clinical-input" placeholder="🔬 Tests Prescribed" required>
                <input type="text" name="results" class="clinical-input" placeholder="📊 Preliminary Results" required>
                <input type="text" name="medicines" class="clinical-input" placeholder="💊 Medications & Dosage" required>
                <input type="text" name="surgeries" class="clinical-input" placeholder="🩹 Surgeries & Notes" required>
            </div>
        </div>
        
        <input type="submit" value="COMMIT RECORD TO TIMELINE" class="btn-push">
    </form>
</div>
<% 
    } // End of if block
%>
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

<script>
    
    function sendOTP() {
    var phone = document.getElementsByName("phone")[0].value;
    if(phone == "") {
        alert("Please enter a phone number first.");
        return;
    }
    
    // Using simple AJAX to call GenerateOTP.jsp
    var xhttp = new XMLHttpRequest();
    xhttp.onreadystatechange = function() {
        if (this.readyState == 4 && this.status == 200) {
            alert(this.responseText);
        }
    };
    xhttp.open("GET", "GenerateOTP.jsp?phone=" + phone, true);
    xhttp.send();
}
    </script>
    
    <script>
    $(document).ready(function() {
        // If the URL contains the results anchor, scroll to it smoothly
        if (window.location.hash === '#extracted-results') {
            $('html, body').animate({
                scrollTop: $("#extracted-results").offset().top
            }, 1000);
        }
    });
</script>

</body>

<!-- Mirrored from p.w3layouts.com/demos/may-2016/13-05-2016/infirmary/web/index.html by HTTrack Website Copier/3.x [XR&CO'2014], Mon, 19 Jan 2026 17:26:23 GMT -->
</html>



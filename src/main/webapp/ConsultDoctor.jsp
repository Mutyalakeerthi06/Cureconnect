<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Online Consultation | CureConnect</title>
    <link href="css/bootstrap.css" rel="stylesheet" type="text/css" />
    <link href="css/style.css" rel="stylesheet" type="text/css" />
    <link href='http://fonts.googleapis.com/css?family=Viga' rel='stylesheet' type='text/css'>
    
    <style>
        .pay-card { 
            background: #fff; 
            padding: 40px; 
            border-radius: 12px; 
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            border-top: 5px solid #00A4E4; 
            margin-top: 50px; 
        }
        .price-tag { 
            font-size: 48px; 
            color: #FDA30E; 
            font-family: 'Viga'; 
            font-weight: bold;
        }
        .btn-pay { 
            background: #00A4E4; 
            color: white; 
            border: none; 
            padding: 15px 30px; 
            font-size: 18px; 
            width: 100%; 
            border-radius: 6px; 
            transition: 0.5s; 
        }
        .btn-pay:hover { 
            background: #FDA30E; 
        }
        .doctor-select {
            height: 45px;
            border: 1px solid #00A4E4;
            border-radius: 4px;
            margin-bottom: 20px;
        }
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
                                                <li class="menu__item"><a href="PatientProfile.jsp" class="menu__link">My Profile</a></li>
                                            </ul>
                                            <ul class="nav navbar-nav menu__list">
                                                <li class="menu__item"><a href="PatientDashboard.jsp" class="menu__link">Dashboard</a></li>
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
<div class="col-md-6 col-md-offset-3 pay-card wow fadeInUp animated">
    <h3 class="text-center" style="color:#00A4E4; font-family:'Viga';">Online Consultation</h3>
    <div class="strip" style="margin: 10px auto; background:#00A4E4; height: 3px; width: 60px;"></div>
    
    <div style="margin-bottom: 20px;">
        <label style="color: #777; font-weight: 700;">1. Filter by Speciality</label>
        <select id="specFilter" class="form-control" style="border: 1px solid #FDA30E;" onchange="filterDoctors()">
            <option value="all">-- Show All Specialities --</option>
            <option value="General Medicine">General Medicine</option>
            <option value="Cardiologist">Cardiologist</option>
            <option value="Neurologist">Neurologist</option>
            <option value="Pediatrician">Pediatrician</option>
        </select>
    </div>

    <form action="ProcessPaymentAction.jsp" method="post">
        <label style="color: #00A4E4; font-weight: 700;">2. Select Your Doctor</label>
        <select name="doctor_id" id="doctorSelect" class="form-control doctor-select" required>
            <option value="" data-spec="all">-- Choose an Available Specialist --</option>
            <%
                try {
                    Class.forName("org.apache.derby.jdbc.ClientDriver");
                    Connection con = DriverManager.getConnection("jdbc:derby://localhost:1527/CureConnect_DB", "scet", "scet");
                    Statement st = con.createStatement();
                    // Querying from DOCTOR_DETAILS as per your corrected table name
                    ResultSet rs = st.executeQuery("SELECT doctorid, name, specialization FROM DOCTOR_DETAILS");

                    while(rs.next()) {
                        String dId = rs.getString("doctorid");
                        String dName = rs.getString("name");
                        String dSpec = rs.getString("specialization");
                        
                        String displayName = (dName != null && !dName.isEmpty()) ? "Dr. " + dName : dId;
            %>
                    <option value="<%= dId %>" data-spec="<%= dSpec %>">
                        <%= displayName %> (<%= dSpec %>)
                    </option>
            <%
                    }
                    con.close();
                } catch (Exception e) {
                    out.println("<option value=''>Error loading list</option>");
                }
            %>
        </select>
        
        <div class="text-center" style="margin: 20px 0;">
            <p style="color: #777;">Consultation Fee</p>
            <div class="price-tag">₹500</div>
        </div>
        
        <input type="submit" value="PAY & START CONSULTATION" class="btn-pay">
    </form>
</div>

<script>
function filterDoctors() {
    var filterValue = document.getElementById("specFilter").value;
    var doctorSelect = document.getElementById("doctorSelect");
    var options = doctorSelect.options;

    for (var i = 0; i < options.length; i++) {
        var docSpec = options[i].getAttribute("data-spec");
        
        if (filterValue === "all" || docSpec === filterValue || i === 0) {
            options[i].style.display = "block";
        } else {
            options[i].style.display = "none";
        }
    }
    // Reset selection to placeholder when filter changes
    doctorSelect.selectedIndex = 0;
}
</script>
</div>

</body>
</html>
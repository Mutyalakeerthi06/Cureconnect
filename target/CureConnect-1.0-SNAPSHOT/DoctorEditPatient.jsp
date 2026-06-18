<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String phone = (String) session.getAttribute("extractedPhone");
    if (phone == null) {
        out.println("<script>alert('No patient selected. Please extract details first.'); window.location.href='DoctorDashboard.jsp';</script>");
        return;
    }

    // Retrieve current values from session 
    String name = (String) session.getAttribute("extractedFullName");
    String dob = (String) session.getAttribute("extractedDOB");
    String gender = (String) session.getAttribute("extractedGender");
    String height = (String) session.getAttribute("extractedHeight");
    String weight = (String) session.getAttribute("extractedWeight");
    String blood = (String) session.getAttribute("extractedBlood");
    String vacc = (String) session.getAttribute("extractedVaccines");
    String allergy = (String) session.getAttribute("extractedAllergies");
    String surgery = (String) session.getAttribute("extractedSurgeries");
    String disability = (String) session.getAttribute("extractedDisability");
    String eName = (String) session.getAttribute("extractedEmergName");
    String ePhone = (String) session.getAttribute("extractedEmergPhone");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Clinical Edit | CureConnect</title>
    <link href="css/bootstrap.css" rel="stylesheet" type="text/css" />
    <link href="css/style.css" rel="stylesheet" type="text/css" />
    <link href='http://fonts.googleapis.com/css?family=Viga' rel='stylesheet' type='text/css'>
    <style>
        body { background: #f4f7f9; font-family: 'Open Sans', sans-serif; }
        .edit-card { background: #fff; padding: 40px; border-radius: 12px; box-shadow: 0 10px 30px rgba(0,0,0,0.1); margin-top: 50px; border-top: 5px solid #00A4E4; }
        .section-head { color: #00A4E4; font-family: 'Viga'; text-transform: uppercase; font-size: 14px; margin-top: 20px; letter-spacing: 1px; }
        label { color: #666; font-size: 12px; margin-top: 10px; display: block; font-weight: 700; }
        input[type="text"] { width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 4px; }
        .btn-save { background: #00A4E4; color: #fff; border: none; padding: 15px; width: 100%; border-radius: 5px; font-weight: 700; margin-top: 30px; transition: 0.5s; }
        .btn-save:hover { background: #FDA30E; }
    </style>
</head>
<body>
<div class="container">
    <div class="col-md-10 col-md-offset-1 edit-card">
        <h3 style="color:#00A4E4; font-family:'Viga';">Clinical Profile Update</h3>
        <p>Updating records for: <strong><%=name%></strong> (Phone: <%=phone%>)</p>
        <div class="strip" style="background:#00A4E4;"></div>

        <form action="DoctorEditPatientAction.jsp" method="post">
            <input type="hidden" name="phone" value="<%=phone%>">
            <div class="row">
                <div class="col-md-6">
                    <h4 class="section-head">Vitals & Identity</h4>
                    <label>Full Name</label><input type="text" name="fullname" value="<%=name%>">
                    <label>Date of Birth</label><input type="text" name="dob" value="<%=dob%>">
                    <label>Gender</label><input type="text" name="gender" value="<%=gender%>">
                    <label>Height (cm)</label><input type="text" name="height" value="<%=height%>">
                    <label>Weight (kg)</label><input type="text" name="weight" value="<%=weight%>">
                    <label>Blood Group</label><input type="text" name="bloodgroup" value="<%=blood%>">
                </div>
                <div class="col-md-6">
                    <h4 class="section-head">Medical History</h4>
                    <label>Vaccinations</label><input type="text" name="vaccinations" value="<%=vacc%>">
                    <label>Allergies</label><input type="text" name="allergies" value="<%=allergy%>">
                    <label>Surgeries</label><input type="text" name="surgeries" value="<%=surgery%>">
                    <label>Disability Status</label><input type="text" name="disability" value="<%=disability%>">
                    <label>Emergency Contact Name</label><input type="text" name="eName" value="<%=eName%>">
                    <label>Emergency Contact Phone</label><input type="text" name="ePhone" value="<%=ePhone%>">
                </div>
            </div>
            <input type="submit" value="SAVE CLINICAL UPDATES" class="btn-save">
        </form>
    </div>
</div>
</body>
</html>
<%@page import="java.util.Random"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String phone = request.getParameter("phone");
    
    if (phone != null && !phone.isEmpty()) {
        // Generate a random 6-digit OTP
        Random rand = new Random();
        int otpValue = 100000 + rand.nextInt(900000);
        String otp = String.valueOf(otpValue);
        
        // Store OTP in session for verification in DoctorExtractAction.jsp
        session.setAttribute("generatedOTP", otp);
        session.setAttribute("otpTargetPhone", phone);
        
        // In a real NHS app, you'd trigger an SMS API here.
        // For your local project, we will alert the OTP for testing.
        out.print("OTP Sent Successfully to " + phone + " (Test Code: " + otp + ")");
    } else {
        out.print("Error: Phone number is required!");
    }
%>
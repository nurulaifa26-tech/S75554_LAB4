<%-- 
    Document   : resultBMI
    Created on : 22 Apr 2026, 11:43:19 am
    Author     : Lenovo
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>BMI Result</title>
    <link rel="stylesheet" type="text/css" href="style.css">
</head>
<body>
    <%@include file="header.jsp" %>
    <div class="container">
        <div class="card">
            <h2 class="form-title">Your BMI Result</h2>
            <div class="result-box">
                <p><strong>BMI Score:</strong> <%= request.getParameter("bmiVal") %></p>
                <p><strong>Category:</strong> <%= request.getParameter("category") %></p>
            </div>
            <br>
            <a href="bmiCalculator.jsp" class="btn btn-back">Back to Calculator</a>
        </div>
    </div>
    <%@include file="footer.jsp" %>
</body>
</html>
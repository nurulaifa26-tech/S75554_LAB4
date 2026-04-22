<%-- 
    Document   : bmiCalculator
    Created on : 21 Apr 2026, 6:09:21 pm
    Author     : Lenovo
--%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>BMI Calculator</title>
    <link rel="stylesheet" type="text/css" href="style.css">
</head>
<body>
    <%@include file="header.jsp" %>
    <div class="container">
        <div class="card">
            <h2 class="form-title">Calculate Your BMI</h2>
            <form action="processBMI.jsp" method="POST">
                <div class="form-group">
                    <label>Weight (kg):</label>
                    <input type="number" step="0.1" name="weight" required>
                </div>
                <div class="form-group">
                    <label>Height (m):</label>
                    <input type="number" step="0.01" name="height" required>
                </div>
                <button type="submit" class="btn btn-submit">Calculate BMI</button>
            </form>
        </div>
    </div>
    <%@include file="footer.jsp" %>
</body>
</html>

<%-- 
    Document   : healthInfo
    Created on : 22 Apr 2026, 11:44:01 am
    Author     : Lenovo
--%>

<%@page import="java.util.ArrayList"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Health Information</title>
    <link rel="stylesheet" type="text/css" href="style.css">
</head>
<body>
    <%@include file="header.jsp" %>
    <div class="container">
        <div class="card">
            <h2 class="form-title">BMI Categories Reference</h2>
            <%
                ArrayList<String[]> info = new ArrayList<>();
                info.add(new String[]{"Underweight", "< 18.5"});
                info.add(new String[]{"Normal", "18.5 - 25.0"});
                info.add(new String[]{"Overweight", "> 25.0"});
            %>
            <table border="1" width="100%" style="border-collapse: collapse; text-align: left;">
                <tr style="background-color: #f2f2f2;">
                    <th style="padding: 10px;">Category</th>
                    <th style="padding: 10px;">BMI Range</th>
                </tr>
                <% for(String[] row : info) { %>
                <tr>
                    <td style="padding: 10px;"><%= row[0] %></td>
                    <td style="padding: 10px;"><%= row[1] %></td>
                </tr>
                <% } %>
            </table>
        </div>
    </div>
    <%@include file="footer.jsp" %>
</body>
</html>
<%-- 
    Document   : processBMI
    Created on : 21 Apr 2026, 6:09:45 pm
    Author     : Lenovo
--%>

<%
    String wStr = request.getParameter("weight");
    String hStr = request.getParameter("height");
    
    // Semak jika input tidak kosong
    if (wStr != null && hStr != null && !wStr.isEmpty() && !hStr.isEmpty()) {
        double weight = Double.parseDouble(wStr);
        double height = Double.parseDouble(hStr);
        
        // Elakkan bahagi dengan kosong
        if (height > 0) {
            double bmi = weight / (height * height);
            
            String category = "";
            if (bmi < 18.5) category = "Underweight";
            else if (bmi <= 25.0) category = "Normal";
            else category = "Overweight";
%>
            <jsp:forward page="resultBMI.jsp">
                <jsp:param name="bmiVal" value="<%= String.format(\"%.2f\", bmi) %>" />
                <jsp:param name="category" value="<%= category %>" />
            </jsp:forward>
<%
        } else {
            out.println("Tinggi mestilah lebih daripada 0!");
        }
    } else {
        out.println("Sila isi borang di bmiCalculator.jsp terlebih dahulu.");
    }
%>
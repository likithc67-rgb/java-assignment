<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Result Page</title>
    <style>
        .result-container { width: 350px; margin: 50px auto; padding: 20px; border: 1px solid #ccc; font-family: Arial, sans-serif; }
        .message { color: green; font-weight: bold; margin-bottom: 20px; }
        .error { color: red; font-weight: bold; margin-bottom: 20px; }
    </style>
</head>
<body>
    <div class="result-container">
        <h2>Processing Result</h2>
        
        <%-- Logic to style based on success or error --%>
        <% String msg = (String)request.getAttribute("message"); %>
        <div class="<%= (msg != null && msg.contains("Error")) ? "error" : "message" %>">
            <%= msg %>
        </div>

        <% if(request.getAttribute("username") != null) { %>
            <h3>Submitted Data:</h3>
            <p><strong>Username:</strong> <%= request.getAttribute("username") %></p>
            <p><strong>Email:</strong> <%= request.getAttribute("email") %></p>
            <p><strong>Designation:</strong> <%= request.getAttribute("designation") %></p>
        <% } %>
        
        <br>
        <a href="index.jsp">Back to Form</a>
    </div>
</body>
</html>
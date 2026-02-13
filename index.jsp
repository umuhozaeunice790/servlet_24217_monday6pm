<%@ page import="java.io.*" %>

<%
String action = request.getParameter("action");

if(action != null){

    if(action.equals("login")){
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        if(password.length() < 8){
            out.println("<p>Hello " + username + ", your password is weak.</p>");
        } else {
            out.println("<p>Welcome " + username + "</p>");
        }
    }

    if(action.equals("redirect")){
        String query = request.getParameter("query");
        response.sendRedirect("https://www.google.com/search?q=" + query);
    }
}
%>

<html>
<head>
    <title>Servlet Assignment</title>
</head>
<body>

<h3>Login</h3>
<form method="post">
    <input type="hidden" name="action" value="login">
    
    Username:
    <input type="text" name="username" required><br><br>

    Password:
    <input type="password" name="password" required><br><br>

    <input type="submit" value="Login">
</form>

<hr>

<h3>Search Redirect</h3>
<form method="post">
    <input type="hidden" name="action" value="redirect">
    
    Enter something:
    <input type="text" name="query" required><br><br>

    <input type="submit" value="Search">
</form>

</body>
</html>


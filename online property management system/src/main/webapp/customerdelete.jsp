<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1" import ="java.sql.* ,com.oreilly.servlet.*,java.sql.Date.*,java.util.*,java.io.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<% 
	String email=request.getParameter("email");
	Connection con=null;
	Statement st=null;
	ResultSet rs=null;
	Class.forName("com.mysql.jdbc.Driver");  
	con=DriverManager.getConnection("jdbc:mysql://localhost:3307/dreamers","root","root");
	
	PreparedStatement ps=con.prepareStatement("delete  from property where email=?");
    ps.setString(1,email);	    
  
    int n = ps.executeUpdate();
    if(n==1){
    	%>
    	<jsp:forward page="customerviewprofile.jsp"/>
    	<%
    }
    else{
    	%>
    	<jsp:forward page="customerviewprofile.jsp"/>
    	<%
    }
  
%>

</body>
</html>
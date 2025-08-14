<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1" import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<%@ include file="connect.jsp" %>
<%
String email=request.getParameter("email");
String password=request.getParameter("password");

	
	try{
		
		
	PreparedStatement ps=con.prepareStatement("select * from admin_data where email=? and pass=?");
	ps.setString(1,email);
	ps.setString(2,password);
	rs=ps.executeQuery();
	int count=0;
	while(rs.next())
	{
		count++;
		
	}
	if(count==0)
	{  
		%>
		<script>alert("Incorrect Email")</script>
		<jsp:include page="admin.jsp"/>
		
		<%
	}
	else
	{
		session.setAttribute("email", email);
		%>
		<script>alert("Login Successfull")</script>
		<jsp:include page = "adminhome.jsp"/>
		<%
	}
	
}
catch(Exception e)
{
	e.printStackTrace();
}
	


%>
</body>
</html>